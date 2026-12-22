![Gen Interface TC](./assets/og-image.png)

# Gen Interface TC

Gen Interface TC 主要是為了解決 [Inter](https://github.com/rsms/inter) 英文字體與 Noto Sans TC（[思源黑體 TC](https://github.com/adobe-fonts/source-han-sans)）直接混排時，大小比例、基線與粗細視覺不夠一致的問題。本專案參考 **Yamato Iizuka** 的數值與調整方法，微調字重、字距與垂直對齊，讓中英混排更適合閱讀；與原版 [Gen Interface JP](https://github.com/yamatoiizuka/gen-interface-jp) 不同的是，Gen Interface TC 保留了台灣慣用的置中標點與正體中文字形寫法。

> 本專案為改作自 **Yamato Iizuka** 的 **[Gen Interface JP](https://github.com/yamatoiizuka/gen-interface-jp)** 之**非官方衍生版本**，與原作者無官方從屬關係。

## 下載與安裝

### 安裝字型（TTF）

- **[點我下載](./fonts/GenInterfaceTC.zip?raw=true)** - 大約 75.6 MB  
- GenInterfaceTC.zip（內含 `Gen Interface TC` 與 `Gen Interface TC Display` 共 16 個字重 `.ttf` 檔及 `OFL.txt` 授權）

安裝方式：

- **Windows**：解壓縮後全選 `.ttf` 檔案，點選右鍵 →「安裝」（或「為所有使用者安裝」）。
- **macOS**：解壓縮後全選 `.ttf` 檔案雙擊，於「字體簿（Font Book）」點選「安裝」。

### 網頁字型（Webfont）

網頁字型依照 [Google Fonts 的正體中文切割方式](https://github.com/googlefonts/nam-files) 將字型切成多個 WOFF2 子集並搭配 `unicode-range`，瀏覽器只會下載頁面實際用到的字，載入速度遠快於單一完整字型檔。

#### 方式一：透過 CDN（jsDelivr）引入

發佈至 npm 後，可直接引入 `cdn/*.css`（內含絕對路徑 WOFF2）：

```html
<head>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/gen-interface-tc@latest/cdn/400.css" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/gen-interface-tc@latest/cdn/display-800.css" />
</head>
```

#### 方式二：透過 npm 安裝

```bash
npm install gen-interface-tc
```

```js
import "gen-interface-tc/400.css";
import "gen-interface-tc/display-800.css";
```

#### 方式三：自行架站（Self-host）

將建置產出的 `dist/webfont/gen-interface-tc/` 整個資料夾複製到網站的靜態資源目錄（請保持 CSS 與 `w/` 資料夾在同一層）：

```html
<head>
  <link rel="stylesheet" href="/fonts/gen-interface-tc/400.css" />
  <link rel="stylesheet" href="/fonts/gen-interface-tc/display-800.css" />
</head>
```

#### 在 CSS 中指定字型

```css
body {
  font-family: "Gen Interface TC", sans-serif;
  font-weight: 400; /* 100–800 */
}

h1,
h2 {
  font-family: "Gen Interface TC Display", sans-serif;
  font-weight: 800; /* 100–800 */
}
```

#### 可用的 CSS 清單

- `all.css`：全部 16 種樣式（2 字族 × 8 字重）
- `100.css` – `800.css`：Gen Interface TC 各字重
- `display-100.css` – `display-800.css`：Gen Interface TC Display 各字重

## 字體特色與規格

### 字族與字重

本字型提供 **2 個字族** × **8 種字重**（`100` Thin / `200` ExtraLight / `300` Light / `400` Regular / `500` Medium / `600` SemiBold / `700` Bold / `800` ExtraBold）：

![一般版與 Display 版差異](./assets/compare-display.png)

| 比較項目 | Gen Interface TC | Gen Interface TC Display |
| --- | --- | --- |
| **適用場景** | 內文、按鈕、表單、表格等一般 UI（約 `12–18px`） | 主標題、標語、大數字看板等大字展示（約 `24px` 以上） |
| **拉丁字型** | `Inter`（光學尺寸 `14`，字腔較開闊、易讀性高） | `Inter Display`（光學尺寸 `32`，筆畫更俐落緊湊） |
| **中文字距** | 加寬字距（一般 `+30`、標點 `+45`），小字不擁擠 | 原始緊湊字距（`+0`），放大當標題不會鬆散 |
| **對應 CSS** | `100.css` – `800.css` | `display-100.css` – `display-800.css` |

**使用時機建議**：

- **`Gen Interface TC`**：文章內文、側邊欄選單、按鈕、輸入框、表格數據、提示訊息等 **20px 以下** 的介面文字；若整站只想載入一套字族，直接用一般版即可涵蓋大多數情境。
- **`Gen Interface TC Display`**：首頁主標（Hero Title）、文章大標題（`h1`、`h2`）、卡片焦點數字或海報標語等 **24px 以上** 的大字；不建議用於小字內文，因為字距較緊在小尺寸下會偏擠。

### 標點半形（`ss09`）

預設標點會先收窄至 `palt` 的 34%；開啟 `ss09` 後，`，、。「」` 等標點改為半形寬度（同時內建 `halt`／`vhal` 以支援瀏覽器的 `text-spacing-trim`），適合資訊密度較高的 UI。

![預設標點與 ss09 標點半形對比](./assets/compare-ss09.png)

```css
.compact {
  font-feature-settings: "ss09";
}
```

### 思源黑體日文版與正體中文版的差異

![思源黑體正體中文版與日文版差異](./assets/compare-jp-tc.png)

本專案以 `Noto Sans TC` 取代原專案的 `Noto Sans JP`，而非直接使用日文版字型，主要差異如下：

| 比較項目 | 思源黑體日文版（Noto Sans JP） | 思源黑體正體中文版（Noto Sans TC） |
| --- | --- | --- |
| **標點符號位置** | `，、。；：` 等標點位於字框**左下角／靠邊**（日文排版習慣） | `，、。；：` 等標點位於字框**正中央**（台灣正體排版習慣） |
| **漢字字形寫法** | 採用日本漢字標準（JIS），部分字的筆畫結構與正體中文不同（如 `直`、`骨`、`海`、`次`、`返`、`令` 等） | 採用台灣正體中文標準字形，符合正體閱讀習慣 |
| **字元收錄重點** | 以日文常用漢字與假名為核心，部分正體常用字可能缺字或字形不自然 | 完整涵蓋正體中文常用與次常用字、台灣標點與注音符號 |
| **網頁字型切割** | 依日文使用頻率分塊（`japanese_default.txt`），用於正體網頁會觸發大量冷門切塊下載 | 依正體中文使用頻率分塊（`traditional-chinese_default.txt`），正體網頁載入更精簡快速 |

### 微調參數總覽

以下整理本字型在合併 Inter 與 Noto Sans TC 時所使用的視覺微調設定：

#### 1. 尺寸與基線

![尺寸比例與基線對齊](./assets/compare-baseline.png)

![字高與垂直對齊](./assets/compare-alignment.png)

| 項目 | 設定值 | 說明 |
| --- | --- | --- |
| 輸出解析度 | `2048 UPM` | 對齊 Inter 原生規格，避免拉丁字形輪廓失真 |
| 中文字縮放 | `92.5%` | 讓中文字與 Inter 大寫字母視覺大小一致 |
| 基線上移 | `+25`（以 1000 UPM 計） | 讓中文字與拉丁字母對齊同一條光學基線 |
| 垂直行高 | 以 Inter 為主 | 確保介面行高與 Inter 一致 |

#### 2. 字重對應

![字重視覺平衡](./assets/compare-weight.png)

由於 Noto Sans TC 在相同數值下視覺較細，各字重皆以視覺對齊 Inter 筆畫粗細微調；最細與最粗兩端則從 Inter 變量字體微調輸出：

| 輸出字重 | 名稱 | Noto Sans TC 字重 | Inter 來源 |
| --- | --- | --- | --- |
| `100` | Thin | `100` | 變量字體（字重 `125`，光學尺寸 `14` / Display `32`） |
| `200` | ExtraLight | `270` | 靜態 ExtraLight |
| `300` | Light | `355` | 靜態 Light |
| `400` | Regular | `465` | 靜態 Regular |
| `500` | Medium | `575` | 靜態 Medium |
| `600` | SemiBold | `690` | 靜態 SemiBold |
| `700` | Bold | `800` | 靜態 Bold |
| `800` | ExtraBold | `900` | 變量字體（字重 `775`，光學尺寸 `14` / Display `32`） |

#### 3. 字距（以 1000 UPM 計）

![介面內文與字距](./assets/compare-paragraph.png)

| 字族 | 一般字元 | 標點與假名 | 直排中文 |
| --- | --- | --- | --- |
| **Gen Interface TC** | `+30` | `+45` | `+9` |
| **Gen Interface TC Display** | `+0` | `+0` | `+0` |

- 製表符、方塊符號、連續破折號與刪節號（如 `‥` `⋯` `〰` `⸺` `⸻`）不額外加寬，維持連續拼接不斷裂。

#### 4. 標點與細節調整

- **標點寬度**：`、。，．「」『』【】（）！？：；` 等 50 個全形標點與符號，預設先收窄 34%；開啟 `ss09` 時進一步收窄為半形寬度。
- **符號保留**：帶圈數字與字母（`①-⑨`、`⓪`、`Ⓐ-Ⓩ`）、方框字母（`🄰-🅉`）及 `※ ⊕ ⊖ ⊗ ⊘ ◯` 強制採用 Noto Sans TC 字形，維持中文排版風格。
- **其他清理**：清除極端直排符號（`〱-〵`）避免撐大行高，補齊零寬控制字元避免出現豆腐字，網頁字型則採用 Google Fonts 正體中文分塊策略。

## 專案結構

```text
assets/                # README 預覽與對比圖
demo/
  index.html           # 靜態字體對比測試頁（使用 jsDelivr CDN）
fonts/
  GenInterfaceTC.zip   # 桌面字型壓縮包（含 16 個 TTF 與 OFL.txt）
src/
  font/                # 字型產生（核心建置與比例字寬處理）
  webfont/             # 網頁字型 CSS 與子集 WOFF2
  release/             # 發佈打包（GitHub zip / npm 套件）
  parallel.py          # 多進程平行建置工具
  project_metadata.py  # 讀取 pyproject.toml 版本號
tests/                 # 建置與打包單元測試
vendor/
  fonts/
    Inter-4.1/         # Inter 靜態與變量原始字型（含 LICENSE.txt）
    Noto_Sans_TC/      # Noto Sans TC 變量原始字型（含 OFL.txt）
  nam-files/           # googlefonts/nam-files 正體中文切割表（含 LICENSE）
```

建置產物皆輸出至 `dist/`，不納入版本控制。

## 原作者與致謝

本專案衍生改作自 **[Gen Interface JP](https://github.com/yamatoiizuka/gen-interface-jp)**：

- **原專案作者**：**Yamato Iizuka**（[yamatoiizuka.com](https://yamatoiizuka.com) / [@yamatoiizuka](https://github.com/yamatoiizuka)）
- **原專案儲存庫**：<https://github.com/yamatoiizuka/gen-interface-jp>

核心建置流程（包含比例字寬 `palt` 烘焙、字距調整、`ss09` 標點半形、`Inter` 與思源黑體的字重對齊與基線微調等）皆源自原作者的架構與參數設計。本版本將日文字體來源 `Noto Sans JP` 替換為正體中文 `Noto Sans TC`，並將網頁字型切割策略調整為正體中文（`traditional-chinese_default.txt`）。感謝原作者以 MIT／SIL OFL 1.1 授權公開專案。

上游字型與資料來源：

- **Inter 4.1**：The Inter Project Authors（[rsms/inter](https://github.com/rsms/inter)，SIL OFL 1.1）
- **Noto Sans TC / Source Han Sans（思源黑體 TC）**：Adobe / Google（[adobe-fonts/source-han-sans](https://github.com/adobe-fonts/source-han-sans)，SIL OFL 1.1）
- **googlefonts/nam-files**：Google LLC（[googlefonts/nam-files](https://github.com/googlefonts/nam-files)，Apache-2.0）

## 授權

- 本儲存庫的建置腳本與原始碼採用 [MIT License](LICENSE)，並保留原作者 **Yamato Iizuka** 的著作權聲明。
- 產生的字型檔採用 [SIL Open Font License 1.1](https://openfontlicense.org/)。發佈時隨附的 `OFL.txt` 保留了 Gen Interface JP、Gen Interface TC、Inter 與 Adobe（思源黑體）的著作權聲明。
- 依 OFL 規定，修改後的字型名稱不可使用保留字型名稱「Source」。
- `vendor/` 內的第三方檔案各自依照隨附的授權條款。
