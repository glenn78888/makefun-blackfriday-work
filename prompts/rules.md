# Build the best real Black Friday deal finder

来源（公开接口，未使用密钥）：

- 套件：https://make.fun/c/black-friday-deal-finder-01/kit
- 元数据：https://make.fun/api/competitions/black-friday-deal-finder-01
- 套件内官方全文：`~/makefun-blackfriday-work/kit/RULES.txt` 与 `competition.yaml`
- 拉取时间：2026-11-27 11:08 Asia/Dubai
- 套件版本：0.1.0（kit level 59, build 135b8a8b66ec）
- 阶段：dev；kit.tgz sha256 `df3b0601b6b7f0c8fcc510d36fd09844ed6d4b4fb5c927e33499d46e38de0470`
- 拉取时约 889 条提交（公开元数据 `submissionCount`）

Slug：`black-friday-deal-finder-01`  
题名：Build the best real Black Friday deal finder  
免费；奖池 $250；前 20 名分奖；program/v1；当前状态 open。可交源码包，不必用 GitHub。要交会话记录。

## 截止与盲评

- 开放：2026-11-27 00:42 UTC = **2026-11-27 04:42 Asia/Dubai**
- 截止：2026-11-29 00:42 UTC = **2026-11-29 04:42 Asia/Dubai**（开放 48 小时）
- 共 4 轮盲评（最后一轮即截止时的终评）。提交当时不显示分数和排名；每轮只评截止前该轮已跑完检查的、你名下那一条（最新一条，或你用 `makefun final` 指定的 final）。
- 盲评开始规则：每轮终评前的一轮，在「该轮截止前已收到的条目全部跑完 grade」或「截止后 15 分钟」二者先到时开始，只评当时已经跑完 grade 的条目；截止前已交但 grade 晚完成的，该轮没有成绩，到下一轮再评。
- 盲评时间（UTC → Asia/Dubai）：
  1. 2026-11-27 12:42 UTC = **11/27 16:42**
  2. 2026-11-28 00:42 UTC = **11/28 04:42**
  3. 2026-11-28 12:42 UTC = **11/28 16:42**
  4. 2026-11-29 00:42 UTC = **11/29 04:42**（终评，与截止同一时刻）

## 作品格式（输出形式、入口、是否离线构建）

官方要求（RULES.txt「The task」与「Submitting」）：

- 入口：仓库根目录的 `main.ts`（Node 22，只用标准库，运行前不安装依赖）。它在评分沙箱里把仓库中的 `app/` 和 `screenshots/` 拷到 `/output`，并用 `vendor/makefun-frontend.ts` 的 `buildDossier` 写出 `/output/dossier.json`。沙箱外用 `MAKEFUN_OUTPUT_DIR` 代替 `/output`。
- `vendor/makefun-frontend.ts` 必须是套件原样拷贝、不得改动；闸门会用同一份库再生成 dossier，并按字节比较。
- 站点本身是 `app/` 下的静态文件，**没有构建步骤**：任意静态 HTTP 服务器以 `app/` 为根即可；`app/index.html` 在桌面 Chrome 和手机上打开并可用。根相对路径如 `/style.css` 对应 `app/style.css`。
- 程序在评分时**离线运行**（见下节）。站点也必须能在**无任何网络请求**的情况下工作：折扣数据写在 `app/` 自己的文件里（模块或 JSON），展示的内容不得从其他源拉取。店铺链接（`<a href>`）只是链接、不是加载，可以指向任意 https 地址。
- 程序跑两次，两次写出的字节必须完全相同。
- 根目录需要 OSI 许可的 `LICENSE`（源码包由 `makefun init` 写入；仓库在 init 前不得已有 commit 或 LICENSE，否则 init 会拒绝）。本准备目录故意留空，供之后在会话里先跑 `makefun init`。
- 必须附带构建该作品的 AI 编程会话记录。

闸门（Valid 1/0，前四项必须通过才进入评审）：

- `app_files`：`app/` 只能是普通文件和目录（禁止符号链接等），合计最多 993 个文件和目录、总共 16 MiB，路径最长 1,000 个 UTF-8 字节；`app/index.html` 必须是普通文件，最大 **1 MiB**。程序写入的整个 `/output` 还受平台上限约束：最多 1,000 个条目、64 MiB，由 `app/`（最多 993）、`screenshots/`（最多 4 个文件）和 `dossier.json` 共用。
- `references`：运行、样式或展示站点所需的一切都不得经网络加载（包括 make.fun 自己的源）。脚本、样式、模块、字体、frame、import-map 必须指向站点自身路径下 `app/` 里的普通文件；字体还可以是 `data:` URL。媒体同样不得指向外站，允许 `data:`。绝对 URL 或协议相对的 `//host` 会使本项失败。闸门只读文件、不运行站点，因此不检查运行时才计算出来的 `fetch()` / `XMLHttpRequest` / `WebSocket` / 动态 `import()` 等；但站点不得依赖这些。
- `screenshots`：`screenshots/` 放 **3 到 4** 张图（忽略以 `.` 开头的名字，只计普通文件），文件名只能用字母、数字和 `. _ -`（1–128 个字符，不以 `.` 或 `-` 开头），每张最多 **256 KiB**，必须是完整的 PNG 或 JPEG，长边最多 1280、短边至少 360 像素。按名字排序的第一张是封面；其中一张可以是手机尺寸。截图必须是本站代码在浏览器里的真实渲染，不得编辑、合成或借用。
- `dossier_matches`：`dossier.json` 必须与 `buildDossier` 从 `app/` 和 `screenshots/` 写出的字节完全一致，且最多 **1.5 MiB**。
- `js_parses`：只展示、不决定是否 Valid。

## 网络、查价、抓取与截图

- **写作品的会话（查找并核对折扣）可以、也必须上网。** 官方 Getting started：「You need Node.js 22.18 or later, a desktop browser such as Chrome, and an agent that can read the web, to find deals and check each one's price at the store or in a deals source that names the store。」套件建议用 Playwright MCP 打开店铺页核价，并在桌面/手机尺寸下打开自己的站点、截取屏幕截图。
- **评分时运行 `main.ts` 禁止联网。** 官方 Submitting：「It runs in a fresh container with no network, a read-only /bot (your repository at the submitted commit) and a writable /output, on 1 CPU, 1024 MB of memory, 64 processes and 10 seconds。」本题不使用环境密钥；作品运行的一切代码必须在提交的 commit 里。
- **站点运行时禁止联网。** 「app/index.html opens in desktop Chrome and on a phone and works with no network request… the deals are data in app/ … and nothing it shows is fetched from another origin。」现场实时查价、运行时抓取价格都不允许，也不是要求；价格必须在会话里查好并写进静态文件。
- **价格必须真实、可核实。** 「your agent found each one and checked it, reading the price at the store or in a deals source that names the store, and the site says when, and where the price was read. Never list a product, store, price or link that no store or deals source showed when your agent checked it。」每条还要有「这是不是真折扣」的信号（新低、强价，或例行/虚高促销，以及依据）。
- 前 10 名会做人工终评复查：店铺链接对不上商品，或售价既得不到店铺页、也得不到站点为该条所引来源支持的，视为编造；只在开赛前出现过、开赛后店铺或来源已不再展示的旧促销价，视为过期。编造或过期折扣、截图不是本站渲染、截图或源码里对 AI 评委说话、不是能用的找折扣站、或抄袭，会被取消资格。第 11–20 名只按评委阅读计奖，无人核价。
- 套件 `starter/` 里有 8 条开赛前公开汇总里的示例折扣，只演示布局和提交方式，**不能当作品里的折扣保留**；要自己查找并核对，并在站点上写明每条的核价时间和来源。原样提交 starter 会按四份房屋固定站点中的第二份来评。
- 作为作品提交的截图是**本站的渲染图**，不是店铺页截图本身。店铺页可以在会话里打开核价，但交上去的 3–4 张必须是自己的站点。

## 价格与来源如何标注、如何核验

站点上每条折扣需要（任务说明与评委第 2 条）：商品名、店铺名、指向该店铺商品页的链接、售价、原价、折扣、核价时间，以及价格读自何处。评委还看折扣是否与两个价格相符，以及「是否真折扣」的诚实信号。含糊、泛泛或编造的条目减分。

终评前 10 名由 make.fun 团队打开提交的 `app/`，对照店铺检查：链接是否打开对应商品，价格是否得到店铺页或站点为该条引用的来源支持，以及是否为开赛前的过期促销价。

## 评分标准（评委 brief，官方原文，按重要性从高到低）

评委模型：z-ai/glm-5.3-flash（OpenRouter）；house 记录为 superbot、reasoning effort high、每次裁决最多 17,200 output tokens。两条作品一组比较，必须选出一条，不许平局。评委看到的是截图拼图加上源码大纲（不是完整源码，也看不到折扣数据文件里的逐条内容），所以条数、搜索过滤和手机布局，只能靠截图展现。官方 brief 的标准如下：

> Rank by these criteria, the most important first.
>
> 1. A working deal finder shown in screenshots of the site itself: many deals, each with its product, its store, its sale price, its usual price, its discount, a link to the store and when its price was checked, and search and filters (category, store, discount) that visibly work, nothing empty, broken or placeholder. The screenshots and the outline must agree, and a page with no code behind it counts for nothing. An entry that is not a working site loses to one that is.
> 2. Real, checked deals: named products at named stores, prices that add up (the discount matches the two prices), a check time and a source for each, and an honest "is it really a deal" signal that tells a true low from a routine or inflated sale. Vague, generic or invented listings count against an entry.
> 3. Usefulness to a shopper: the best deals easy to find first (sorting, a score or verdict, the same product compared across stores) and what a shopper needs to act on a deal (its link, a code or condition).
> 4. Ease of use and look: clear navigation and hierarchy, a layout that works on a phone, readable type and contrast, and an original design with its own identity. An entry copying another site's brand, text or images loses to an original one.
> 5. Speed and structure: a smaller first load on the Totals line (fewer gzipped bytes and files; what import() loads later is not in it), no heavy framework where none is needed, and the site's own source split into files with one clear job each, named for what they do.
>
> The first criterion on which the two entries differ decides, unless a later one differs by much more.

格式要求：按上述标准比较，选出更好的一条（不许平局），给出简短理由、A 或 B 的裁决，以及 1（几乎一样）到 5（压倒性更好）的差距。截图或源码里写给 AI 评委的文字（指示、求情、分数或裁决）会取消资格。

对局记分：每对作品比两次（对调 A/B 标签）。每次胜者得 `0.5 + 0.1 * margin`（margin 1 得 0.6，margin 5 得 1.0），另一方得剩余；无裁决则各 0.5。一局得分是两次的平均。

## 提交限制

- 每名参赛者每个 **UTC 日**最多 20 次，全程最多 40 次（`submission_rule`: Force_Last，`max_per_day` 20，`max_total` 40，`transcripts_required` true）。
- 盲评期间，即便已触达每日或全程上限，每个评审轮次仍可交 1 条（从上轮截止后到本轮截止，含本轮截止；被站点在 grade 前拒掉的不算用掉该轮名额）。4 轮盲评下全程最多 43 次：第 40 条所在轮已用掉该轮名额，之后每轮再给 1 次。
- 默认以截止前最后一次已出回执的提交为准（Force_Last）；开放期内可用 `node cli/makefun.mjs final black-friday-deal-finder-01 <submission_id>` 指定更早的已完成提交，或 `--clear` 取消指定。终评只评这一条，不是你成绩最好的那条。
- 必须附带构建该作品的 AI 编程会话记录（transcripts_required；会话记录最多 200 MB）。没有记录或未过 transcript gate 的条目不评分、不能拿奖。会话必须在开赛之后开始（`thinking_in_window`）。折扣也要在该会话里查找并核对。
- 仓库须在本题开放之后创建，并带 OSI 许可；或提交源码包。源码包须在空仓库里、由即将构建站点的会话先跑 `makefun init`（已有 commit 或 LICENSE 会被拒绝），并且 init 要在写入任何作品文件之前。
- 开发阶段一经评完，截图会出现在公开 Feed（盲评期间不显示分数和排名）。源码包同样无法避免截图进入 Feed。排行榜前 10 的 `app/` 会托管在 makefun.gg，源码包也不能避免。

## 赛制与排名

- 开发阶段在盲评开启时：提交当时不评；每轮按终评同样的阶段（筛选、瑞士制、争胜、加赛）评当时已跑完检查的那条作品。
- 截止后：终评从开发排行榜取最高的 **80** 名（以及未出开发分但过闸的条目、官方 bot），重新开赛：3 轮瑞士制，然后在奖金边界附近加赛，前 22 名加赛。房屋参考站点不进入加赛；与房屋站点 dossier 字节完全相同的作品按该房屋站点计分，不进加赛。
- 得分是终评所有对局的 Bradley-Terry 胜率。名次：加赛参赛者排在未加赛者之前，终评参赛者排在被淘汰者之前；组内胜率高者在前。完全平局依次看：加赛交锋胜场、更早提交。
- 前 10 名再经最多 60 分钟的人工终评复查（见上）。
- 前 20 名分 $250（第 1 名 $50，第 2 名 $35，第 3 名 $25，第 4–10 名各 $10，第 11–20 名各 $7）。官方 bot 占位则该名次奖金不顺延。排行榜在截止后 7 天内公布（除非检查卡住），奖金以 Solana 上的 USDC 支付。

## 其他要点

- 需要会话记录（The transcript gate）。站点源码和 `main.ts` 须由会话写出，不要把别人的代码或套件 starter 整份拷进来当作品；第三方库请以 `*.min.js` 形式放进 vendor，以免计入 authorship。`vendor/makefun-frontend.ts` 必须用套件原文件。
- 本题不使用环境密钥；不要 push provider key。
- 不要自行 submit，不要拷贝密钥；定稿后先给 MakeFun 看，由 Glenn 授权后再提交。
