From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: Update typst packages as of 06-24-2025
Date: Tue, 24 Jun 2025 05:43:52 +0000
Message-ID: <419456.patch.d6859b38d11f@nixpkgs.nixlore.dev>
In-Reply-To: <419456@nixpkgs.nixlore.dev>
References: <419456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419456/commits/d6859b38d11f6118723a3ab074ca6dae1dd03a19
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typst/typst-packages-from-universe.toml   | 2870 ++++++++++++++++-
 1 file changed, 2830 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 46d7c4dba3e0..183c00c244c4 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -58,6 +58,18 @@ license = [
 ]
 homepage = "https://git.sr.ht/~slowjo/typst-abbr"
 
+[abiding-ifacconf."0.2.0"]
+url = "https://packages.typst.org/preview/abiding-ifacconf-0.2.0.tar.gz"
+hash = "sha256-AxEtfnFBgRjYgn+PIw6uMES+VtXjDmfnH4NaGDdkFy8="
+typstDeps = [
+    "ctheorems_1_1_3",
+]
+description = "An IFAC-style paper template to publish at conferences for International Federation of Automatic Control"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/avonmoll/ifacconf-typst"
+
 [abiding-ifacconf."0.1.0"]
 url = "https://packages.typst.org/preview/abiding-ifacconf-0.1.0.tar.gz"
 hash = "sha256-Vmx78w1m78eX0tIoHZsyR/Kh61cP/l5YqlhSeWjwG28="
@@ -106,6 +118,22 @@ license = [
 ]
 homepage = "https://github.com/roaldarbol/academicv"
 
+[accelerated-jacow."0.1.4"]
+url = "https://packages.typst.org/preview/accelerated-jacow-0.1.4.tar.gz"
+hash = "sha256-VQ6n3x5GFa/SHglDNlkN09xBoOYYrwTkfVeRSgjmt0I="
+typstDeps = [
+    "glossy_0_7_0",
+    "lilaq_0_1_0",
+    "physica_0_9_5",
+    "unify_0_7_1",
+]
+description = "Paper template for conference proceedings in accelerator physics"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/accelerated-jacow/"
+
 [accelerated-jacow."0.1.3"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.1.3.tar.gz"
 hash = "sha256-rdamQ3duwAyaQNJqdZ7QdOJ22fTs5l0aSVu5Ykv78bQ="
@@ -162,6 +190,16 @@ license = [
 ]
 homepage = "https://github.com/eltos/accelerated-jacow/"
 
+[acrostiche."0.5.2"]
+url = "https://packages.typst.org/preview/acrostiche-0.5.2.tar.gz"
+hash = "sha256-49mE2p7lh6AfiMcXQuPctfPoKuvN4f9/KMnUXe/o4uA="
+typstDeps = []
+description = "Manage acronyms and their definitions in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Grisely/packages"
+
 [acrostiche."0.5.1"]
 url = "https://packages.typst.org/preview/acrostiche-0.5.1.tar.gz"
 hash = "sha256-Zh/Q9tMunWN6X4jU47r/c7WPafIHA/9lBtuGJSumGO8="
@@ -300,6 +338,18 @@ license = [
 ]
 homepage = "https://github.com/Julian702/typst-packages"
 
+[adaptable-pset."0.2.0"]
+url = "https://packages.typst.org/preview/adaptable-pset-0.2.0.tar.gz"
+hash = "sha256-KmqIP2i8j9URZfKgTq4f1M91yeAfwJ4QXTrwUdHGsxE="
+typstDeps = [
+    "showybox_2_0_2",
+]
+description = "A flexible problem set template, perfect for technical courses"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/stuxf/adaptable-pset"
+
 [adaptable-pset."0.1.1"]
 url = "https://packages.typst.org/preview/adaptable-pset-0.1.1.tar.gz"
 hash = "sha256-DAb7eSgVZe5gW92GB5byfOn4qUuzMOTmMotJtWjxR/c="
@@ -344,6 +394,16 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/Typst-checklist-template"
 
+[aero-navigator."0.1.0"]
+url = "https://packages.typst.org/preview/aero-navigator-0.1.0.tar.gz"
+hash = "sha256-dL1ZqZsWcAOuPIS2bVl94XqEEYIdX7RfM97lyhl/29g="
+typstDeps = []
+description = "A Navigation Log, developed to replace multiple pages of notes and provide a succinct template to manage all the information needed as a Cross Country Pilot"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tristanduncombe/aero-navigator"
+
 [ailab-isetbz."0.1.0"]
 url = "https://packages.typst.org/preview/ailab-isetbz-0.1.0.tar.gz"
 hash = "sha256-1VmymGotEYdX/RuIncMg7c61E3uC/KTgUNzFr0TWo7Q="
@@ -384,6 +444,18 @@ license = [
 ]
 homepage = "https://github.com/fuchs-fabian/typst-template-aio-studi-and-thesis"
 
+[alchemist."0.1.6"]
+url = "https://packages.typst.org/preview/alchemist-0.1.6.tar.gz"
+hash = "sha256-+P34Ok62beVlxLq86Do3PWl7ispM4k3VvNxpEMEB/Ts="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "A package to render skeletal formulas using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/alchemist"
+
 [alchemist."0.1.5"]
 url = "https://packages.typst.org/preview/alchemist-0.1.5.tar.gz"
 hash = "sha256-2gwsoRkHkcKr6Skvi41yq5y53kD8vRMAyvzBS1NRWZY="
@@ -577,6 +649,16 @@ license = [
 ]
 homepage = "https://github.com/platformer/typst-algorithms"
 
+[algorithmic."1.0.0"]
+url = "https://packages.typst.org/preview/algorithmic-1.0.0.tar.gz"
+hash = "sha256-PANFP/4IuLSVMn6SbECdEvSsyYc9KHJn7Ztqfl6DA4c="
+typstDeps = []
+description = "Algorithm pseudocode typesetting for Typst, inspired by algorithmicx in LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/typst-algorithmic"
+
 [algorithmic."0.1.0"]
 url = "https://packages.typst.org/preview/algorithmic-0.1.0.tar.gz"
 hash = "sha256-oN5Yl0cWJ5QgzdNIePdQd2hD+uFL+DWcAdPilQ+oM6U="
@@ -603,7 +685,7 @@ homepage = "https://github.com/Raunak12775/aloecius-aip"
 
 [amlos."0.2.1"]
 url = "https://packages.typst.org/preview/amlos-0.2.1.tar.gz"
-hash = "sha256-8fo8mYIedny52OXlJ5M2ops8fTBRXOJ9auT27CWFPME="
+hash = "sha256-dKIik7BOkCBjAphoTnO+cz/+HBLaaLu8mPrs/41AoS0="
 typstDeps = []
 description = "Amlos makes list of symbols"
 license = [
@@ -674,6 +756,16 @@ license = [
     "MIT",
 ]
 
+[anr-aapg-fanmade."0.1.0"]
+url = "https://packages.typst.org/preview/anr-aapg-fanmade-0.1.0.tar.gz"
+hash = "sha256-wUiQczOQwvzZtXHd6uPuezMRyuF6mXQEYWs6TBtmBn0="
+typstDeps = []
+description = "Typst templates for ANR AAPG: grant proposals for the French National Research Agency"
+license = [
+    "ISC",
+]
+homepage = "https://gitlab.com/gasche/anr-aapg-fanmade-typst-template/"
+
 [ansi-render."0.8.0"]
 url = "https://packages.typst.org/preview/ansi-render-0.8.0.tar.gz"
 hash = "sha256-JAtWsp1lvhY+J9OIf5x+4ihEN2kcCoXg2R5HFI9r0nY="
@@ -842,6 +934,26 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/typst-anti-matter"
 
+[apa7-ish."0.2.2"]
+url = "https://packages.typst.org/preview/apa7-ish-0.2.2.tar.gz"
+hash = "sha256-o/iWSpiCWnJwtPhNkkWAoLK+NrHRR//RoHI30PP6RI4="
+typstDeps = []
+description = "Manuscript template that (mostly) complies with APA7 Style (Work in Progress"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mrwunderbar666/typst-apa7ish"
+
+[apa7-ish."0.2.1"]
+url = "https://packages.typst.org/preview/apa7-ish-0.2.1.tar.gz"
+hash = "sha256-yvVrefdVGh8S4CCIs64SQxUDzulLcZAlWGIvzhif0dE="
+typstDeps = []
+description = "Typst Template that (mostly) complies with APA7 Style (Work in Progress"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mrwunderbar666/typst-apa7ish"
+
 [apa7-ish."0.2.0"]
 url = "https://packages.typst.org/preview/apa7-ish-0.2.0.tar.gz"
 hash = "sha256-v9wA1y7hwjfF3yxwaSETM7ifymTT/HasN02vE+0dMFo="
@@ -862,6 +974,18 @@ license = [
 ]
 homepage = "https://github.com/mrwunderbar666/typst-apa7ish"
 
+[ape."0.4.0"]
+url = "https://packages.typst.org/preview/ape-0.4.0.tar.gz"
+hash = "sha256-rlOMgzE9+1OrwLA4ng6gZQoa/oceq4IUKF8TbgOnPVc="
+typstDeps = [
+    "cetz_0_3_2",
+    "cetz-plot_0_1_1",
+]
+description = "Stop monkeying around with your layouts! Get sophisticated with Ape for Typst"
+license = [
+    "MIT",
+]
+
 [ape."0.3.2"]
 url = "https://packages.typst.org/preview/ape-0.3.2.tar.gz"
 hash = "sha256-XY+eBfWembY260n2YHH6xS+Nv/O2Z/XQNNafOXkinmg="
@@ -932,6 +1056,18 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[arborly."0.3.1"]
+url = "https://packages.typst.org/preview/arborly-0.3.1.tar.gz"
+hash = "sha256-c+7milmTqT1pjCkWvXY9vOZ1M7ZhOn25uHESzWo7NqY="
+typstDeps = [
+    "mantys_1_0_1",
+]
+description = "A library for producing beautiful syntax tree graphs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pearcebasmanm/arborly"
+
 [arborly."0.3.0"]
 url = "https://packages.typst.org/preview/arborly-0.3.0.tar.gz"
 hash = "sha256-/5uZL6VbHbNkof5ffFuqnzl1EALCaZ4wdxrYn+IjdSU="
@@ -1237,6 +1373,21 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/bamdone-rebuttal"
 
+[barcala."0.1.2"]
+url = "https://packages.typst.org/preview/barcala-0.1.2.tar.gz"
+hash = "sha256-TrQa+i1lZP7CF7pHLF1BvTIzaYGimIiyVp5/S8/ZCYo="
+typstDeps = [
+    "fancy-units_0_1_1",
+    "lilaq_0_2_0",
+    "physica_0_9_5",
+    "valkyrie_0_2_2",
+]
+description = "A report template for UNLP students, specially for engineering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JuanM04/barcala"
+
 [barcala."0.1.1"]
 url = "https://packages.typst.org/preview/barcala-0.1.1.tar.gz"
 hash = "sha256-CrtqR7G1X0Uert3ZILtxBn50feB6VtgyR3DoJFvDkok="
@@ -1284,6 +1435,16 @@ license = [
 ]
 homepage = "https://github.com/GabrielDTB/basalt-backlinks"
 
+[basalt-lib."1.1.0"]
+url = "https://packages.typst.org/preview/basalt-lib-1.1.0.tar.gz"
+hash = "sha256-iB6KV62vA6IAl8r5LuKohUOVc35oyyhsMrLUeU/H21A="
+typstDeps = []
+description = "Note taking utilities / Zettelkasten framework"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/GabrielDTB/basalt-lib"
+
 [basalt-lib."1.0.0"]
 url = "https://packages.typst.org/preview/basalt-lib-1.0.0.tar.gz"
 hash = "sha256-zZg+aIQ+7lEVlRfa8Twi+lOzkgaDJ4lwUl+IY+1UyIg="
@@ -1336,6 +1497,18 @@ license = [
 ]
 homepage = "https://github.com/polylux-typ/basic"
 
+[basic-report."0.3.0"]
+url = "https://packages.typst.org/preview/basic-report-0.3.0.tar.gz"
+hash = "sha256-AMmfXmqp4ckLYl4tF0Rm9C5AqYuWSq5jQw6xqo20xNc="
+typstDeps = [
+    "hydra_0_6_1",
+]
+description = "A simple template for reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/basic-report-typst-template"
+
 [basic-report."0.2.0"]
 url = "https://packages.typst.org/preview/basic-report-0.2.0.tar.gz"
 hash = "sha256-WXemvfXuIw/fBgJ9adUjcbovK797F1lPXvcKLELrs00="
@@ -1384,6 +1557,18 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/basic-report-typst-template"
 
+[basic-resume."0.2.8"]
+url = "https://packages.typst.org/preview/basic-resume-0.2.8.tar.gz"
+hash = "sha256-L2+gbjKcciwj/2xAGiKhkU6Uj8cXahP1ZrX+um1RgmA="
+typstDeps = [
+    "scienceicons_0_1_0",
+]
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/stuxf/basic-typst-resume-template"
+
 [basic-resume."0.2.7"]
 url = "https://packages.typst.org/preview/basic-resume-0.2.7.tar.gz"
 hash = "sha256-qKv8c853nKkPEzW04MEoa4wK0/6dm0lDG6rKU+f6OpI="
@@ -1690,6 +1875,16 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/board-n-pieces"
 
+[bob-draw."0.1.1"]
+url = "https://packages.typst.org/preview/bob-draw-0.1.1.tar.gz"
+hash = "sha256-NVQEcDtCTA3ZjuzhYJX3syWWnAfPDlY3Qusk3ipehR0="
+typstDeps = []
+description = "svgbob for typst, powered by wasm"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LucaCiucci/bob-typ"
+
 [bob-draw."0.1.0"]
 url = "https://packages.typst.org/preview/bob-draw-0.1.0.tar.gz"
 hash = "sha256-cIMRYn4olOWSMeG7Y7YuF28jx0J1HJv8ZocJ8GJiygc="
@@ -1700,9 +1895,20 @@ license = [
 ]
 homepage = "https://github.com/LucaCiucci/bob-typ"
 
+[bone-resume."0.3.1"]
+url = "https://packages.typst.org/preview/bone-resume-0.3.1.tar.gz"
+hash = "sha256-ExZTdl1lFzyqLs8hyV55awurZ7ITRo5bHuc++YpYM7A="
+typstDeps = [
+    "oxifmt_0_2_1",
+]
+description = "A colorful resume template for chinese"
+license = [
+    "Apache-2.0",
+]
+
 [bone-resume."0.3.0"]
 url = "https://packages.typst.org/preview/bone-resume-0.3.0.tar.gz"
-hash = "sha256-K7aEUrw64QqZrxgjWhpEk/bf0lpC0BJ+0uVBhfduxkk="
+hash = "sha256-xZHJwcR0HZxwHBIntpc1IXChrpKZ1faDV6U6IEgdhio="
 typstDeps = [
     "oxifmt_0_2_1",
 ]
@@ -1758,6 +1964,16 @@ license = [
     "Apache-2.0",
 ]
 
+[boxed-sheet."0.1.0"]
+url = "https://packages.typst.org/preview/boxed-sheet-0.1.0.tar.gz"
+hash = "sha256-Es5jOwqOPhtbE3vZJKEoH2W/WFJyRdOLVS/fJ7pVcMc="
+typstDeps = []
+description = "A automatical colored and well organised cheatsheet template for writing daily notes with colored bounding box and line titles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LZHMS/CheatSheet.git"
+
 [boxr."0.1.0"]
 url = "https://packages.typst.org/preview/boxr-0.1.0.tar.gz"
 hash = "sha256-7/BI8so0a2VnjP99d7FR9SiMKN2MXrcH8gPX8UvV6Gg="
@@ -2021,6 +2237,34 @@ license = [
 ]
 homepage = "https://github.com/cu1ch3n/caidan"
 
+[callisto."0.2.4"]
+url = "https://packages.typst.org/preview/callisto-0.2.4.tar.gz"
+hash = "sha256-tXrlQemxWFQlIdr6Hv4wn74gZz+kkohFhafosxGfi0c="
+typstDeps = [
+    "based_0_2_0",
+    "cmarker_0_1_3",
+    "mitex_0_2_5",
+]
+description = "Import Jupyter notebooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/knuesel/callisto"
+
+[callisto."0.2.3"]
+url = "https://packages.typst.org/preview/callisto-0.2.3.tar.gz"
+hash = "sha256-E68idAY+E49HaOV11V0C/AiSVms2OU9/vm8Sp1A40Yo="
+typstDeps = [
+    "based_0_2_0",
+    "cmarker_0_1_3",
+    "mitex_0_2_5",
+]
+description = "Import Jupyter notebooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/knuesel/callisto"
+
 [callisto."0.2.2"]
 url = "https://packages.typst.org/preview/callisto-0.2.2.tar.gz"
 hash = "sha256-uX1REI/dk8FlXAE7mGGOI6IuJQh73gWNd5ZOhjrd/gw="
@@ -2069,6 +2313,15 @@ license = [
 ]
 homepage = "https://codeberg.org/kotatsuyaki/canonical-nthu-thesis"
 
+[cartao."0.2.0"]
+url = "https://packages.typst.org/preview/cartao-0.2.0.tar.gz"
+hash = "sha256-EN47shdewOszij89m1kqWciX9C27PGTIfpJsV29zA+s="
+typstDeps = []
+description = "Dead simple, printable, flashcards with Typst"
+license = [
+    "MIT",
+]
+
 [cartao."0.1.0"]
 url = "https://packages.typst.org/preview/cartao-0.1.0.tar.gz"
 hash = "sha256-x1KHuXZo1e1OX3ZjGSVwnQmjSUGeOsaq37gywsUP0wY="
@@ -2078,6 +2331,18 @@ license = [
     "MIT",
 ]
 
+[casson-uom-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/casson-uom-thesis-0.1.1.tar.gz"
+hash = "sha256-K7J3knhLJtA7SZzC7KWCTksBps9B9sxRVkEuAQbb0sU="
+typstDeps = [
+    "wordometer_0_1_4",
+]
+description = "Typst template based upon The University of Manchester Presentation of Theses Policy which relates to the examination of doctoral and MPhil degrees at The University of Manchester and applies to full-time and part-time postgraduate research students of the following degrees: Doctoral degrees: Doctor of Philosophy (PhD); Doctor of Medicine (MD) Doctor of Business Administration (DBA); Professional, Engineering and Enterprise Doctorates; Master of Philosophy (MPhil). This template has been checked to be compliant with the 2024 requirements. Responsibility for ensuring compliance with the University of Manchester Presentation of Theses Policy remains with the candidate"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ALEX-CASSON-LAB/uom_phd_thesis_typst_template"
+
 [casson-uom-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/casson-uom-thesis-0.1.0.tar.gz"
 hash = "sha256-MskcdQvh8V3WhwTvKkm9rRKJ5fsvn8JoJwbCjLgMaVQ="
@@ -2100,6 +2365,19 @@ license = [
 ]
 homepage = "https://github.com/jiang131072/casual-szu-report"
 
+[catppuccin."1.0.0"]
+url = "https://packages.typst.org/preview/catppuccin-1.0.0.tar.gz"
+hash = "sha256-/CwHqCb4TTtto9NNn7SqKtC2L/L1ZqqRkczOGTFkxeg="
+typstDeps = [
+    "tidy_0_4_3",
+    "valkyrie_0_2_2",
+]
+description = "🪶 Soothing pastel theme for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/catppuccin/typst"
+
 [ccicons."1.0.1"]
 url = "https://packages.typst.org/preview/ccicons-1.0.1.tar.gz"
 hash = "sha256-A0ANuek+bbtQKOlW39RVvTonfum33Cl3KEhhlWwRwmw="
@@ -2120,6 +2398,15 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-ccicons"
 
+[celluloid."0.1.0"]
+url = "https://packages.typst.org/preview/celluloid-0.1.0.tar.gz"
+hash = "sha256-MIR1y575oBcufXUDNL4I8D1LwHLqBVLW5iU+1QbU4PM="
+typstDeps = []
+description = "A template for writting screenplays based on AMPAS guidelines"
+license = [
+    "Apache-2.0",
+]
+
 [cereal-words."0.1.0"]
 url = "https://packages.typst.org/preview/cereal-words-0.1.0.tar.gz"
 hash = "sha256-nfAUTurQid40lvLFmAZzEbVOaCLYVzcH32nEidrMTpU="
@@ -2130,6 +2417,30 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[cetramed-polylux."0.1.0"]
+url = "https://packages.typst.org/preview/cetramed-polylux-0.1.0.tar.gz"
+hash = "sha256-Dk1efofj8t49L2j751VYLviTJ0TX8FJCfGRFphz3iwQ="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "CeTraMed template for Polylux"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/andreasKroepelin/cetramed-polylux"
+
+[cetz."0.4.0"]
+url = "https://packages.typst.org/preview/cetz-0.4.0.tar.gz"
+hash = "sha256-f4x0/Bm2ivGu17hsYcly2K7R00gJNhbYckAjbczqM8I="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Drawing with Typst made easy, providing an API inspired by TikZ and Processing. Includes modules for plotting, charts and tree layout"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz"
+
 [cetz."0.3.4"]
 url = "https://packages.typst.org/preview/cetz-0.3.4.tar.gz"
 hash = "sha256-UvHEY4klR5Wi0Pk8DYVcfUmLsOnxEGOcjNu6B9/Nr9s="
@@ -2278,6 +2589,18 @@ license = [
 ]
 homepage = "https://github.com/johannes-wolf/typst-canvas"
 
+[cetz-plot."0.1.2"]
+url = "https://packages.typst.org/preview/cetz-plot-0.1.2.tar.gz"
+hash = "sha256-k1spRdo3xHv7NZfFzeXqCQz6lUGogFEkE33LwsYZmuU="
+typstDeps = [
+    "cetz_0_4_0",
+]
+description = "Plotting module for CeTZ"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz-plot"
+
 [cetz-plot."0.1.1"]
 url = "https://packages.typst.org/preview/cetz-plot-0.1.1.tar.gz"
 hash = "sha256-Avs6kQAhaxY2OfnJgBx1Ywyo26Y+MUiE6/7aVd/12Ic="
@@ -2302,6 +2625,18 @@ license = [
 ]
 homepage = "https://github.com/cetz-package/cetz-plot"
 
+[cetz-venn."0.1.4"]
+url = "https://packages.typst.org/preview/cetz-venn-0.1.4.tar.gz"
+hash = "sha256-opsDdUB3F5mpo3185Zyt20bCT0Qb/t8zWRg+PFa/Xk4="
+typstDeps = [
+    "cetz_0_4_0",
+]
+description = "CeTZ library for drawing venn diagrams for two or three sets"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/johannes-wolf/cetz-venn"
+
 [cetz-venn."0.1.3"]
 url = "https://packages.typst.org/preview/cetz-venn-0.1.3.tar.gz"
 hash = "sha256-eoVVTVaKLn3qiRngQ4RYIE0yrDLawVr7KMx3NPqdfv4="
@@ -2400,6 +2735,21 @@ license = [
 ]
 homepage = "https://github.com/sylvanfranklin/chatter"
 
+[cheda-seu-thesis."0.3.4"]
+url = "https://packages.typst.org/preview/cheda-seu-thesis-0.3.4.tar.gz"
+hash = "sha256-PguusfcdtPd1RZ0cLORjsLaPGDFpD7z/GqEaPqbShNw="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "codelst_2_0_2",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+]
+description = "东南大学本科毕设与研究生学位论文模板。UNOFFICIAL Southeast University Thesis Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/csimide/SEU-Typst-Template"
+
 [cheda-seu-thesis."0.3.3"]
 url = "https://packages.typst.org/preview/cheda-seu-thesis-0.3.3.tar.gz"
 hash = "sha256-AkY3KcLDVSODiFyCFCFbC7PiUTYyqL2j8PBvvKTFj0U="
@@ -2878,6 +3228,18 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[cjk-unbreak."0.1.1"]
+url = "https://packages.typst.org/preview/cjk-unbreak-0.1.1.tar.gz"
+hash = "sha256-if3e285Aj86MpsgHI0tyS4NlRH3W5A4VhLl/Yp+vTpc="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Remove spaces caused by line breaks around CJK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KZNS/cjk-unbreak"
+
 [cjk-unbreak."0.1.0"]
 url = "https://packages.typst.org/preview/cjk-unbreak-0.1.0.tar.gz"
 hash = "sha256-i4Rql1otEyJZW1ib987ZACP9u8fx7S8wvMlrZFvLLrI="
@@ -3045,12 +3407,13 @@ license = [
 ]
 homepage = "https://github.com/matisiekpl/agh-typst"
 
-[clean-dhbw."0.2.1"]
-url = "https://packages.typst.org/preview/clean-dhbw-0.2.1.tar.gz"
-hash = "sha256-JAF0qUnqAlKzVU2g8XYrRJRDX2whTeS5rq8Jfo/upk4="
+[clean-dhbw."0.3.1"]
+url = "https://packages.typst.org/preview/clean-dhbw-0.3.1.tar.gz"
+hash = "sha256-aJkpx80Hh56YvrPHSpPW1hYP8UZsbPBwJvq9vlROROM="
 typstDeps = [
     "codelst_2_0_2",
-    "hydra_0_6_0",
+    "glossarium_0_5_6",
+    "hydra_0_6_1",
 ]
 description = "A Typst Template for DHBW"
 license = [
@@ -3058,7 +3421,34 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
 
-[clean-dhbw."0.1.1"]
+[clean-dhbw."0.3.0"]
+url = "https://packages.typst.org/preview/clean-dhbw-0.3.0.tar.gz"
+hash = "sha256-LlBM2JdHYtjYaca9aAIuHAlbYl9YvbrNxeuLi/waUhE="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_6",
+    "hydra_0_6_1",
+]
+description = "A Typst Template for DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
+
+[clean-dhbw."0.2.1"]
+url = "https://packages.typst.org/preview/clean-dhbw-0.2.1.tar.gz"
+hash = "sha256-JAF0qUnqAlKzVU2g8XYrRJRDX2whTeS5rq8Jfo/upk4="
+typstDeps = [
+    "codelst_2_0_2",
+    "hydra_0_6_0",
+]
+description = "A Typst Template for DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
+
+[clean-dhbw."0.1.1"]
 url = "https://packages.typst.org/preview/clean-dhbw-0.1.1.tar.gz"
 hash = "sha256-8m19RwBBzX+WW8THNa1BCJWSF8t3B24Rv53UNlTwTBI="
 typstDeps = [
@@ -3084,6 +3474,34 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
 
+[clean-hwr."0.1.0"]
+url = "https://packages.typst.org/preview/clean-hwr-0.1.0.tar.gz"
+hash = "sha256-on5VP/Qrk2rpn2t3YoEhcs9qgaG/Dyu4S7pkqFvvd1c="
+typstDeps = [
+    "acrostiche_0_5_2",
+    "glossarium_0_5_6",
+    "wordometer_0_1_4",
+]
+description = "A simple and good looking template for the Berlin School for Economics and Law"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/testspieler09/clean-hwr-template"
+
+[clean-math-paper."0.2.1"]
+url = "https://packages.typst.org/preview/clean-math-paper-0.2.1.tar.gz"
+hash = "sha256-DyXu46y/WFZPZeCLkrX/piFhy6lmZZm0ZuTB6CHf6iE="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "i-figured_0_2_4",
+    "rich-counters_0_2_2",
+]
+description = "A simple and good looking template for mathematical papers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JoshuaLampert/clean-math-paper"
+
 [clean-math-paper."0.2.0"]
 url = "https://packages.typst.org/preview/clean-math-paper-0.2.0.tar.gz"
 hash = "sha256-c3pc80WKoTPUmavlZ8BLg/iU89wvuwiI4d0ousSY7oM="
@@ -3221,6 +3639,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[cmarker."0.1.6"]
+url = "https://packages.typst.org/preview/cmarker-0.1.6.tar.gz"
+hash = "sha256-L/lp2Skb/MUxNYmLL1D2MXW/pkQK8Rw6WgkmBIfnc74="
+typstDeps = []
+description = "Transpile CommonMark Markdown to Typst, from within Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SabrinaJewson/cmarker.typ"
+
 [cmarker."0.1.5"]
 url = "https://packages.typst.org/preview/cmarker-0.1.5.tar.gz"
 hash = "sha256-5Y9ucv5QfjvrHG8ZxypW88XjjjB8XWqxm5Y2pwFgQDA="
@@ -3377,6 +3805,15 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-codetastic"
 
+[codex-woltiensis."0.2.0"]
+url = "https://packages.typst.org/preview/codex-woltiensis-0.2.0.tar.gz"
+hash = "sha256-GTw6eEMD27YS1vU1AolE7Jax2Dip4fm6m79WmmJXkws="
+typstDeps = []
+description = "Create student song books like the Codex Woltiensis. Full layout of classical songbook"
+license = [
+    "MIT",
+]
+
 [codex-woltiensis."0.1.0"]
 url = "https://packages.typst.org/preview/codex-woltiensis-0.1.0.tar.gz"
 hash = "sha256-lNBYW8K+UDCKtLTkjg/WZ0AqGJEB+CKZiZpJVRJGvTE="
@@ -3582,6 +4019,18 @@ license = [
 ]
 homepage = "https://codeberg.org/foxy/color-my-agda"
 
+[colorful-boxes."1.4.3"]
+url = "https://packages.typst.org/preview/colorful-boxes-1.4.3.tar.gz"
+hash = "sha256-PVZcbkfRfHU5lgU2K9RNCJqfF+z/qY5JfGget+OTCd4="
+typstDeps = [
+    "showybox_2_0_3",
+]
+description = "Predefined colorful boxes to spice up your document"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lkoehl/typst-boxes"
+
 [colorful-boxes."1.4.2"]
 url = "https://packages.typst.org/preview/colorful-boxes-1.4.2.tar.gz"
 hash = "sha256-vX93MQBxkyIzL+lkR+GEEiVQqT7Bxd0RsY66KfRRnHM="
@@ -3742,6 +4191,28 @@ license = [
 ]
 homepage = "https://github.com/sitandr/conchord"
 
+[conjak."0.2.3"]
+url = "https://packages.typst.org/preview/conjak-0.2.3.tar.gz"
+hash = "sha256-fkmBeHJwFg9GFov7/H3bco1UqNMZxq4sTkt9Ovx7MLE="
+typstDeps = []
+description = "Format numbers in ConJaK conventions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wensimehrp/conjak"
+
+[consketcher."0.1.0"]
+url = "https://packages.typst.org/preview/consketcher-0.1.0.tar.gz"
+hash = "sha256-vKgtYoXFkZcAq4n8sGhTP+WR0o+/DAorlttKMwHObZI="
+typstDeps = [
+    "fletcher_0_5_7",
+]
+description = "Draws control blocks using fletcher and CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-consketcher"
+
 [cram-snap."0.2.2"]
 url = "https://packages.typst.org/preview/cram-snap-0.2.2.tar.gz"
 hash = "sha256-jnIWn0RjxOFLvh0TNJ/GBDr8YJGCq7gV6RCgFw3uZJY="
@@ -4145,6 +4616,19 @@ license = [
     "MIT",
 ]
 
+[cyberschool-errorteaplate."0.1.5"]
+url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.5.tar.gz"
+hash = "sha256-byWzwRm13Vqd1c/bJ/1yZdm1dw+wfg9QwIpTOZSBuJg="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+]
+description = "This is a template originaly made for the Cyberschool of Rennes, a Cybersecurity school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ErrorTeaPot/Cyberschool_template"
+
 [cyberschool-errorteaplate."0.1.4"]
 url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.4.tar.gz"
 hash = "sha256-BHJNjdvj53BHDhvqjkSRk0bLBUzlbYazd+ZXzgj0FSo="
@@ -4221,6 +4705,16 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/dashy-todo"
 
+[datify."0.1.4"]
+url = "https://packages.typst.org/preview/datify-0.1.4.tar.gz"
+hash = "sha256-L4Ke+165ukcmBoWilOeBm0Jvx2vtbMLH+uyUxFyvdF0="
+typstDeps = []
+description = "Datify is a simple date package that allows users to format dates in new ways and addresses the issue of lacking date formats in different languages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jeomhps/datify"
+
 [datify."0.1.3"]
 url = "https://packages.typst.org/preview/datify-0.1.3.tar.gz"
 hash = "sha256-mKkhBH3GiqoQ39/LcWOCrzPqZlaT1JUbXbmCST7f9N4="
@@ -4417,6 +4911,16 @@ license = [
 ]
 homepage = "https://github.com/0rphee/derive-it"
 
+[diagraph."0.3.4"]
+url = "https://packages.typst.org/preview/diagraph-0.3.4.tar.gz"
+hash = "sha256-xhvuq7xva0vIRdxYFrMcQTfcZATfxN+SBbV7ofAx58I="
+typstDeps = []
+description = "Draw graphs with Graphviz. Use mathematical formulas as labels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/diagraph.git"
+
 [diagraph."0.3.3"]
 url = "https://packages.typst.org/preview/diagraph-0.3.3.tar.gz"
 hash = "sha256-RwNjmzaTCjMmBMeSd8WPRIQu44IkN+cYW27P18tqN+4="
@@ -4547,6 +5051,18 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/diagraph.git"
 
+[diatypst."0.6.0"]
+url = "https://packages.typst.org/preview/diatypst-0.6.0.tar.gz"
+hash = "sha256-mBIH+lXGlFoeEfAHKuHoklrg0DT2UxMEjYlfnmx/g+E="
+typstDeps = [
+    "diatypst_0_2_0",
+]
+description = "easy slides in typst - sensible defaults, easy syntax, well styled"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/skriptum/Diatypst"
+
 [diatypst."0.5.0"]
 url = "https://packages.typst.org/preview/diatypst-0.5.0.tar.gz"
 hash = "sha256-OVbxSP8JMJAZXlVi+Sky5S7o66nImHPXW7/lDn0qVwk="
@@ -4634,6 +5150,16 @@ license = [
 ]
 homepage = "https://github.com/tedius-git/divine-words"
 
+[dovenv."0.1.0"]
+url = "https://packages.typst.org/preview/dovenv-0.1.0.tar.gz"
+hash = "sha256-H0yY6dW6FwFTkTE6K8A0UmjSbPbIFuh+RH2ggD6JbZw="
+typstDeps = []
+description = "Smoothly loads environment variables from dotenv (.env) files"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/dotenv-typ"
+
 [down."0.1.0"]
 url = "https://packages.typst.org/preview/down-0.1.0.tar.gz"
 hash = "sha256-GA9mB7xmY68E8058uZ1RsNv1qJ+fhm6zaULfcAfd76A="
@@ -4902,6 +5428,18 @@ license = [
 ]
 homepage = "https://github.com/jmigual/typst-efilrst"
 
+[eggs."0.1.0"]
+url = "https://packages.typst.org/preview/eggs-0.1.0.tar.gz"
+hash = "sha256-e+giwCf/rFnzqeI/aSKh/oMZILsPUn2Wdrb5UCdQoD8="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [electify."0.1.1"]
 url = "https://packages.typst.org/preview/electify-0.1.1.tar.gz"
 hash = "sha256-THxg8Rvy08WCwrOBAjAgyZXsxWtwr1QNgx5mZ3HZob0="
@@ -4922,6 +5460,55 @@ license = [
 ]
 homepage = "https://github.com/G0STG0D/typst-packages"
 
+[elegant-paper."0.1.0"]
+url = "https://packages.typst.org/preview/elegant-paper-0.1.0.tar.gz"
+hash = "sha256-wZrzTcTsXAB4imihHMcViaUUT6KGa8PBJAe00Hg28l8="
+typstDeps = [
+    "zh-kit_0_1_0",
+]
+description = "A Typst template for elegant papers"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/ctypst/elegant-paper-typst"
+
+[elegant-polimi-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/elegant-polimi-thesis-0.1.0.tar.gz"
+hash = "sha256-oacgSwj6UWnvlkibSYHpru0mCCAhw5ES9HprqnRlzbc="
+typstDeps = [
+    "algo_0_3_6",
+    "lovelace_0_3_0",
+    "metalogo_1_2_0",
+    "subpar_0_2_2",
+]
+description = "An unofficial thesis template for the Polytechnic University of Milan"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/PoliMi-PhD-Thesis"
+
+[elembic."1.1.0"]
+url = "https://packages.typst.org/preview/elembic-1.1.0.tar.gz"
+hash = "sha256-O8V0/e1fWZh1UdIHlJM2IU6SGpqvWBwbzkCqyBn91Gg="
+typstDeps = []
+description = "Framework for custom elements and types in Typst"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/PgBiel/elembic"
+
+[elembic."1.0.0"]
+url = "https://packages.typst.org/preview/elembic-1.0.0.tar.gz"
+hash = "sha256-0Fq4/TtbUCRyBJQIBIrwyN5sI1WQuqk0+JE318crR4k="
+typstDeps = []
+description = "Framework for custom elements and types in Typst"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/PgBiel/elembic"
+
 [elsearticle."0.4.2"]
 url = "https://packages.typst.org/preview/elsearticle-0.4.2.tar.gz"
 hash = "sha256-QlnOgnxC5dBlFtBVKlgbdE/QnC3yeIUpT7Kn445HrXI="
@@ -5059,6 +5646,16 @@ license = [
 ]
 homepage = "https://github.com/bkorecic/enunciado-facil-fcfm"
 
+[epsilon."0.1.0"]
+url = "https://packages.typst.org/preview/epsilon-0.1.0.tar.gz"
+hash = "sha256-kdvynZ4VwCz7ejJ4vCp3l5OlPP7Gw8mE0zfrN6JEpCE="
+typstDeps = []
+description = "Numerical root-finding"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/netzwerk2/epsilon"
+
 [eqalc."0.1.3"]
 url = "https://packages.typst.org/preview/eqalc-0.1.3.tar.gz"
 hash = "sha256-8m31R/YQmCJTp3QC7czxIHvELcocZWLkcLgaZw5aYAk="
@@ -5099,6 +5696,16 @@ license = [
 ]
 homepage = "https://github.com/7ijme/eqalc"
 
+[equate."0.3.2"]
+url = "https://packages.typst.org/preview/equate-0.3.2.tar.gz"
+hash = "sha256-WogaNLFpCsysRfkwnxph0OVFJGs9CTKQYYAG9+7xKhA="
+typstDeps = []
+description = "Various enhancements for mathematical expressions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/EpicEricEE/typst-equate"
+
 [equate."0.3.1"]
 url = "https://packages.typst.org/preview/equate-0.3.1.tar.gz"
 hash = "sha256-nEUnNszy1cVaemsqdAmjvj34obYPH3fGfWHX6Rb7ajE="
@@ -5191,6 +5798,16 @@ license = [
 ]
 homepage = "https://github.com/tarunjana/examify"
 
+[examine-ib."0.1.1"]
+url = "https://packages.typst.org/preview/examine-ib-0.1.1.tar.gz"
+hash = "sha256-ETq7Oh6yUjasgA/Z4TtuxWw2fVJtOn/vgDa1wBhBQkc="
+typstDeps = []
+description = "Template for creating exams, tests, quizzes, based on the IB exam formatting"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nycrat/typst-ib-exam-template"
+
 [examit."0.1.1"]
 url = "https://packages.typst.org/preview/examit-0.1.1.tar.gz"
 hash = "sha256-vm0p0uFU943pCQqpAWZI3bIBruQr/ELNzrO5b/NRv3A="
@@ -5202,6 +5819,22 @@ license = [
     "MIT",
 ]
 
+[examora."0.1.0"]
+url = "https://packages.typst.org/preview/examora-0.1.0.tar.gz"
+hash = "sha256-9Rmduuom0ed3YwKXdl68xVGZz8mTfOxUah8UBP6/qJM="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cetz_0_4_0",
+    "cetz-plot_0_1_2",
+    "cuti_0_3_0",
+    "suiji_0_4_0",
+]
+description = "Template for examination paper: 考试试题模板"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pdcxs/examora"
+
 [example."0.1.0"]
 url = "https://packages.typst.org/preview/example-0.1.0.tar.gz"
 hash = "sha256-VH5lAZYFEGfo3FVKoKgiqvmVUjrTlX+MzQI1e/N7oEM="
@@ -5334,6 +5967,16 @@ license = [
 ]
 homepage = "https://github.com/janekfleper/typst-fancy-units"
 
+[fantastic-cv."0.1.0"]
+url = "https://packages.typst.org/preview/fantastic-cv-0.1.0.tar.gz"
+hash = "sha256-4XorIpYhsB6J/FGzfUCJAP8gCPIqBO9AbZG4TcPdDRo="
+typstDeps = []
+description = "A fantastic cv template that is highly customizable and easy to use"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/austinyu/fantastic-cv"
+
 [fauve-cdb."0.1.0"]
 url = "https://packages.typst.org/preview/fauve-cdb-0.1.0.tar.gz"
 hash = "sha256-vc61E1kMUSVpgpQDX3lfUnpFpjenTLVeWa5WuK6TEsA="
@@ -5457,6 +6100,18 @@ license = [
     "MIT",
 ]
 
+[fine-lncs."0.1.0"]
+url = "https://packages.typst.org/preview/fine-lncs-0.1.0.tar.gz"
+hash = "sha256-H2QM5j3Jx6Y/Di7D8yZTlu9AEnKQ7deMVhHwbWnHpjc="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
 [finely-crafted-cv."0.3.0"]
 url = "https://packages.typst.org/preview/finely-crafted-cv-0.3.0.tar.gz"
 hash = "sha256-FIFb++hf4R8p+xzRfAc03wq+i4c8HG+K072KBaPP/mA="
@@ -5487,6 +6142,19 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[finite."0.5.0"]
+url = "https://packages.typst.org/preview/finite-0.5.0.tar.gz"
+hash = "sha256-l8AimokuwprzRMbjy3Cmq/d20x/ZfM2YyAiYD9EO0i4="
+typstDeps = [
+    "cetz_0_3_4",
+    "t4t_0_4_3",
+]
+description = "Typst-setting finite automata with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-finite"
+
 [finite."0.4.1"]
 url = "https://packages.typst.org/preview/finite-0.4.1.tar.gz"
 hash = "sha256-wQe8Rb63gPqULtmKglYzJsXKNNZlgngwhGUPgQ0MpDQ="
@@ -5561,6 +6229,16 @@ license = [
     "MIT",
 ]
 
+[flagada."0.2.0"]
+url = "https://packages.typst.org/preview/flagada-0.2.0.tar.gz"
+hash = "sha256-kXIHE69IXN9ibklRoVMB8RWDVWCaspU6B+fuWNo1VAI="
+typstDeps = []
+description = "A package to generate countries flags, selecting country based on its ISO3166-1 code"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/samrenault/flagada"
+
 [flagada."0.1.0"]
 url = "https://packages.typst.org/preview/flagada-0.1.0.tar.gz"
 hash = "sha256-tyDAcymyVhl9B+u5Abl5hU2vwB7D1uIDyZEnxwU18RQ="
@@ -5583,6 +6261,30 @@ license = [
 ]
 homepage = "https://codeberg.org/Kuchenmampfer/flautomat"
 
+[fleck."0.1.0"]
+url = "https://packages.typst.org/preview/fleck-0.1.0.tar.gz"
+hash = "sha256-bhiJPN8JxJ5gh4ZfzrXbfIe3z4i90pc2ge+le4FZBnw="
+typstDeps = []
+description = "Reimplementation of Latex Coffee Stains in typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leiserfg/fleck"
+
+[fletcher."0.5.8"]
+url = "https://packages.typst.org/preview/fletcher-0.5.8.tar.gz"
+hash = "sha256-kiqiNzFU4imhPnwzwV1bGgGfS3mZOo96JsKboA5yjtU="
+typstDeps = [
+    "cetz_0_3_4",
+    "tidy_0_4_1",
+    "touying_0_5_5",
+]
+description = "Draw diagrams with nodes and arrows"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jollywatt/typst-fletcher"
+
 [fletcher."0.5.7"]
 url = "https://packages.typst.org/preview/fletcher-0.5.7.tar.gz"
 hash = "sha256-jsLbE6cHDTjDelrGkB2CSIqfGaeAeQ1RcQRDBx3hA9k="
@@ -5819,6 +6521,20 @@ license = [
 ]
 homepage = "https://github.com/Jollywatt/typst-fletcher"
 
+[flow."0.3.2"]
+url = "https://packages.typst.org/preview/flow-0.3.2.tar.gz"
+hash = "sha256-MXoV4FUiXltFY6DXxxLHCwoTs9u8DExruOJzXT20nyE="
+typstDeps = [
+    "cetz-plot_0_1_1",
+    "whalogen_0_3_0",
+]
+description = "A few templates and too many scattered utils"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/MultisampledNight/flow"
+
 [flow."0.3.1"]
 url = "https://packages.typst.org/preview/flow-0.3.1.tar.gz"
 hash = "sha256-YwXzPmBurBdyOeuspshwbLRd4XSdiSlzK28J80k2+Fw="
@@ -5865,6 +6581,20 @@ license = [
 ]
 homepage = "https://github.com/MultisampledNight/flow"
 
+[flyingcircus."3.3.0"]
+url = "https://packages.typst.org/preview/flyingcircus-3.3.0.tar.gz"
+hash = "sha256-lOCr2yWHFdGlshaSRh67W+OAAu/6HPfl3j34V28eKc8="
+typstDeps = [
+    "cetz_0_4_0",
+    "cetz-plot_0_1_2",
+    "cuti_0_2_1",
+]
+description = "For creating homebrew documents with the same fancy style as the Flying Circus book? Provides simple commands to generate a whole aircraft stat page, vehicle, or even ship"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tetragramm/flying-circus-typst-template"
+
 [flyingcircus."3.2.1"]
 url = "https://packages.typst.org/preview/flyingcircus-3.2.1.tar.gz"
 hash = "sha256-dmqOomiW/j5fNEyPqUho6Xsg/5qtQlfPwmMigqK+acg="
@@ -6125,6 +6855,16 @@ license = [
 ]
 homepage = "https://github.com/liuguangxi/fractusist"
 
+[frame-it."1.2.0"]
+url = "https://packages.typst.org/preview/frame-it-1.2.0.tar.gz"
+hash = "sha256-DWn68Fo+tw//7J9SGE0BmhoXB/Rtv9Y4tsvxWssAhqI="
+typstDeps = []
+description = "Beautiful, flexible, and integrated. Display custom frames for theorems, environments, and more. Attractive visuals with syntax that blends seamlessly into the source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/marc-thieme/frame-it"
+
 [frame-it."1.1.2"]
 url = "https://packages.typst.org/preview/frame-it-1.1.2.tar.gz"
 hash = "sha256-kQ3ThqquoBUsn9WW0R93FTAGnkdyGc4dOc9XfZNOzPg="
@@ -6419,6 +7159,18 @@ license = [
 ]
 homepage = "https://github.com/connortwiegand/game-theoryst"
 
+[gantty."0.3.0"]
+url = "https://packages.typst.org/preview/gantty-0.3.0.tar.gz"
+hash = "sha256-yfyaSGb3c8+ZnyJdF3gfI+faUbjhZI0qhYMXCRPh6nk="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "Create gantt charts using datetimes"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://gitlab.com/john_t/typst-gantty"
+
 [gantty."0.2.0"]
 url = "https://packages.typst.org/preview/gantty-0.2.0.tar.gz"
 hash = "sha256-AFrlAvMhIeQ8yP9Oa8ID4eO9eA4jGzEGxI6BnBjHlik="
@@ -6663,9 +7415,9 @@ license = [
 ]
 homepage = "https://github.com/RolfBremer/typst-glossary"
 
-[glossarium."0.5.4"]
-url = "https://packages.typst.org/preview/glossarium-0.5.4.tar.gz"
-hash = "sha256-OXkASSsWbK2IjoRK6n8L1VLOLKqoj184+2Nl1KrAGh8="
+[glossarium."0.5.6"]
+url = "https://packages.typst.org/preview/glossarium-0.5.6.tar.gz"
+hash = "sha256-PSJistNVYaEt1VjLxTzieSrOCNKkdbl8x5JWrF/6qfM="
 typstDeps = []
 description = "Glossarium is a simple, easily customizable typst glossary"
 license = [
@@ -6673,8 +7425,28 @@ license = [
 ]
 homepage = "https://github.com/typst-community/glossarium"
 
-[glossarium."0.5.3"]
-url = "https://packages.typst.org/preview/glossarium-0.5.3.tar.gz"
+[glossarium."0.5.5"]
+url = "https://packages.typst.org/preview/glossarium-0.5.5.tar.gz"
+hash = "sha256-XduxdzVNbGQJoZgrK0z0nEQ9UfMYsJYakWM5m88S0As="
+typstDeps = []
+description = "Glossarium is a simple, easily customizable typst glossary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/glossarium"
+
+[glossarium."0.5.4"]
+url = "https://packages.typst.org/preview/glossarium-0.5.4.tar.gz"
+hash = "sha256-OXkASSsWbK2IjoRK6n8L1VLOLKqoj184+2Nl1KrAGh8="
+typstDeps = []
+description = "Glossarium is a simple, easily customizable typst glossary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/glossarium"
+
+[glossarium."0.5.3"]
+url = "https://packages.typst.org/preview/glossarium-0.5.3.tar.gz"
 hash = "sha256-rStKB+t5GHdJlTW62hptnnR+jNQSfnum+EGXTJkY/4M="
 typstDeps = []
 description = "Glossarium is a simple, easily customizable typst glossary"
@@ -7063,6 +7835,30 @@ license = [
     "MIT",
 ]
 
+[grape-suite."3.1.0"]
+url = "https://packages.typst.org/preview/grape-suite-3.1.0.tar.gz"
+hash = "sha256-lIeuFWj6l5wbDTucXEHBk+3vdalMIVbBcjD7Sys1ovA="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Library of templates for exams, seminar papers, homeworks, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/piepert/grape-suite"
+
+[grape-suite."3.0.0"]
+url = "https://packages.typst.org/preview/grape-suite-3.0.0.tar.gz"
+hash = "sha256-r3iVzGFb1WZb/u8COdUYzzYfIj80+ociUAdl74XbuZU="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Library of templates for exams, seminar papers, homeworks, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/piepert/grape-suite"
+
 [grape-suite."2.0.0"]
 url = "https://packages.typst.org/preview/grape-suite-2.0.0.tar.gz"
 hash = "sha256-c0LlnyarxBx8LBmAk51QDuBPbMZRiHfRb7bcrUn9Zfw="
@@ -7159,6 +7955,34 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-great-theorems"
 
+[griddle."0.2.0"]
+url = "https://packages.typst.org/preview/griddle-0.2.0.tar.gz"
+hash = "sha256-FK20bs4kRQfBjOMZUfyqxEDtecTNWPgDd+fqTP42foE="
+typstDeps = []
+description = "Design and visualize crossword puzzles"
+license = [
+    "GPL-3.0-or-later",
+]
+
+[griddle."0.1.0"]
+url = "https://packages.typst.org/preview/griddle-0.1.0.tar.gz"
+hash = "sha256-kRgED72g/Pqsg/dYGdvO4dPky43OyQA8mJGGtZcihz0="
+typstDeps = []
+description = "Design and visualize crossword puzzles"
+license = [
+    "GPL-3.0-or-later",
+]
+
+[gridlock."0.4.0"]
+url = "https://packages.typst.org/preview/gridlock-0.4.0.tar.gz"
+hash = "sha256-Sg/yyiXtb8ihX6iOholHHrXDn/vT+LaZzXs1U56uJ1I="
+typstDeps = []
+description = "Grid typesetting in Typst"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/ssotoen/gridlock"
+
 [gridlock."0.3.0"]
 url = "https://packages.typst.org/preview/gridlock-0.3.0.tar.gz"
 hash = "sha256-B/o48gnSfhS01A7MjfXdIkbGlPOLQ3ag6Pq02VDHccg="
@@ -7189,6 +8013,26 @@ license = [
 ]
 homepage = "https://github.com/ssotoen/gridlock"
 
+[grotesk-cv."1.0.4"]
+url = "https://packages.typst.org/preview/grotesk-cv-1.0.4.tar.gz"
+hash = "sha256-NMRU0vPoGT5xrbG/lcGwMs0vsaV56rwEmacQ+1SF2iM="
+typstDeps = []
+description = "A clean CV and cover letter template based on Brilliant-cv and fireside templates"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/AsiSkarp/grotesk-cv"
+
+[grotesk-cv."1.0.3"]
+url = "https://packages.typst.org/preview/grotesk-cv-1.0.3.tar.gz"
+hash = "sha256-DLwp5MxSZ3gTZV0rzxvpKYwl6unCdT49JatUuqdhvZs="
+typstDeps = []
+description = "A clean CV and cover letter template based on Brilliant-cv and fireside templates"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/AsiSkarp/grotesk-cv"
+
 [grotesk-cv."1.0.2"]
 url = "https://packages.typst.org/preview/grotesk-cv-1.0.2.tar.gz"
 hash = "sha256-Vo+LH70Ny+28MxE06YXmg+YuCzLkiNHXP+ytUqL/DKg="
@@ -7344,7 +8188,7 @@ homepage = "https://github.com/34j/typst-hagakiii"
 
 [hamnosys-includer."0.1.0"]
 url = "https://packages.typst.org/preview/hamnosys-includer-0.1.0.tar.gz"
-hash = "sha256-kLu2ci0HW9sRpop9HZ1Hd8UcBrozLcn4LDuubXrFjKM="
+hash = "sha256-t1aYMwmrttYE9XPIMVKJbXw75tr8jy5dEaYK4T0aqJ8="
 typstDeps = []
 description = "For using HamNoSys in Typst"
 license = [
@@ -7800,6 +8644,22 @@ license = [
 ]
 homepage = "https://github.com/hei-templates/hei-synd-report"
 
+[hei-synd-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/hei-synd-thesis-0.2.0.tar.gz"
+hash = "sha256-GZCE71ji6RNfjeF4FSFkacMbo8p8sIdvoAU0/lM1w34="
+typstDeps = [
+    "codelst_2_0_2",
+    "fractusist_0_3_2",
+    "glossarium_0_5_6",
+    "icu-datetime_0_1_2",
+    "wordometer_0_1_4",
+]
+description = "A thesis template tailored to the Systems Engineering (Synd) program at the HEI-Vs School of Engineering, Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hei-templates/hei-synd-thesis"
+
 [hei-synd-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/hei-synd-thesis-0.1.1.tar.gz"
 hash = "sha256-arCFWYx4S/nitZSMlrgRjXdzz1ro/eM1cEBk9gZUeUs="
@@ -7843,6 +8703,39 @@ license = [
 ]
 homepage = "https://github.com/gnist-dev/herodot"
 
+[heroic."0.1.0"]
+url = "https://packages.typst.org/preview/heroic-0.1.0.tar.gz"
+hash = "sha256-3L551obRnGGTg0j0vfeKJ+QJbfA6yhkDFlW+CEWLjQU="
+typstDeps = []
+description = "Use Heroicons in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-heroic"
+
+[hhn-unitylab-thesis-template."0.0.2"]
+url = "https://packages.typst.org/preview/hhn-unitylab-thesis-template-0.0.2.tar.gz"
+hash = "sha256-JaL4bV591+AiFXijkuQBFhoDGYhfU8ZwPyxrp0S9o08="
+typstDeps = [
+    "cetz_0_3_4",
+    "chronos_0_2_1",
+    "circuiteria_0_2_0",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "dining-table_0_1_0",
+    "fletcher_0_5_7",
+    "glossarium_0_5_4",
+    "tablem_0_2_0",
+    "tablex_0_0_9",
+    "timeliney_0_2_0",
+    "wrap-it_0_1_1",
+]
+description = "The official Thesis Template from the Usability and Interaction Technology Laboratory (UniTyLab) of the Heilbronn University (HHN"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ferrys93de/UniTyLab-Thesis-Template"
+
 [hhn-unitylab-thesis-template."0.0.1"]
 url = "https://packages.typst.org/preview/hhn-unitylab-thesis-template-0.0.1.tar.gz"
 hash = "sha256-nUUMm1vlguTyfcHyMZ3MwzFCwCRxtFo3VLiDYyUegYE="
@@ -8087,6 +8980,16 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/hydra"
 
+[hyperscript."0.1.0"]
+url = "https://packages.typst.org/preview/hyperscript-0.1.0.tar.gz"
+hash = "sha256-hLI4ySFGMsHfncaaZFpVDsbERfcEv32D8RTTtAJvHMc="
+typstDeps = []
+description = "Hyperscript-style HTML creation for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tshort/hyperscript"
+
 [i-figured."0.2.4"]
 url = "https://packages.typst.org/preview/i-figured-0.2.4.tar.gz"
 hash = "sha256-508q3J4Sj5QnxexJndtbrvekcBpuLjyv9Bkt7QgdkPk="
@@ -8195,6 +9098,18 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[iconic-salmon-fa."1.1.0"]
+url = "https://packages.typst.org/preview/iconic-salmon-fa-1.1.0.tar.gz"
+hash = "sha256-bw31SUHRLwJnoHAwtnhfCjl+mBXjv6eqEvMfcxj3KFM="
+typstDeps = [
+    "fontawesome_0_5_0",
+]
+description = "A Typst library for Social Media references with icons based on Font Awesome"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Bi0T1N/typst-iconic-salmon-fa"
+
 [iconic-salmon-fa."1.0.0"]
 url = "https://packages.typst.org/preview/iconic-salmon-fa-1.0.0.tar.gz"
 hash = "sha256-7Pmqj+FuJXb8uercaHoW5bTGPYtYqyRdwa1ZLcZJlAY="
@@ -8567,6 +9482,15 @@ license = [
 ]
 homepage = "https://github.com/talal/ilm"
 
+[impaginato."0.1.0"]
+url = "https://packages.typst.org/preview/impaginato-0.1.0.tar.gz"
+hash = "sha256-pQPxm8ggBP0YBMSu4fiHK4/h7h1SGrhZPdeTOBXwOBE="
+typstDeps = []
+description = "A practical flyer to print and cut at home"
+license = [
+    "MIT",
+]
+
 [imprecv."1.0.1"]
 url = "https://packages.typst.org/preview/imprecv-1.0.1.tar.gz"
 hash = "sha256-q0y6QunluYMFNTJKlUqFheRDKzkQ7L7cuOKCX37/PXU="
@@ -8587,6 +9511,19 @@ license = [
 ]
 homepage = "https://github.com/jskherman/imprecv"
 
+[impressive-impression."0.1.0"]
+url = "https://packages.typst.org/preview/impressive-impression-0.1.0.tar.gz"
+hash = "sha256-bcnoPACzE3kI/ZXxjEqb2UzCeklM8Ofk9hD0l831ZJ4="
+typstDeps = [
+    "fontawesome_0_5_0",
+    "nth_1_0_1",
+]
+description = "A Typst template for a professional and readable curriculum vitae"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JeppeKlitgaard/impressive-impression"
+
 [in-dexter."0.7.0"]
 url = "https://packages.typst.org/preview/in-dexter-0.7.0.tar.gz"
 hash = "sha256-yzRnJe14VYyYWSYAs3pEDDZLU8QfBfC2sK1OP0Bkc50="
@@ -8859,6 +9796,68 @@ license = [
 ]
 homepage = "https://github.com/danielFHcode/typst-screenplay"
 
+[iversymbols."1.0.0"]
+url = "https://packages.typst.org/preview/iversymbols-1.0.0.tar.gz"
+hash = "sha256-AwzFq8VodBokrIFXF3iWJM+iOGA5UV0xiPrwyssVxmk="
+typstDeps = []
+description = "Symbols definition for Iversonian languages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/glpda/typst-iversymbols"
+
+[jaconf."0.3.0"]
+url = "https://packages.typst.org/preview/jaconf-0.3.0.tar.gz"
+hash = "sha256-b5um0HbkDzjEGf+4BQ0jl3/kzQ1K/WLnPM8Yf/ezEKU="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese academic conference papers. 日本語の学会論文テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
+
+[jaconf."0.2.0"]
+url = "https://packages.typst.org/preview/jaconf-0.2.0.tar.gz"
+hash = "sha256-5xmilnRul9O9qoUX0+P/OFa7++jVxu7a3+W2uoKBQtU="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese academic conference papers. 日本語の学会論文テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
+
+[jaconf."0.1.0"]
+url = "https://packages.typst.org/preview/jaconf-0.1.0.tar.gz"
+hash = "sha256-PhIVlUMIVpcIuWUG9vp9eFLZf1g3qsq/oUCNK3NPEDE="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese academic conference papers. 国内学会論文の日本語テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
+
+[jaconf-mscs."0.1.1"]
+url = "https://packages.typst.org/preview/jaconf-mscs-0.1.1.tar.gz"
+hash = "sha256-6Ha6XG1TOmrRRg2PNWKl/3XKAnE+TJdWrzfSlnRfXnk="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese conference paper of engineering. 工学系の日本語学会論文テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
+
 [jaconf-mscs."0.1.0"]
 url = "https://packages.typst.org/preview/jaconf-mscs-0.1.0.tar.gz"
 hash = "sha256-Vvp2RFqMP2/Uho0VrA4ZE3DXJuj3cy5cPRaxv280x1o="
@@ -8872,6 +9871,29 @@ license = [
 ]
 homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
 
+[jastylest."0.1.0"]
+url = "https://packages.typst.org/preview/jastylest-0.1.0.tar.gz"
+hash = "sha256-PCCVfomVgNn6R4R77vwK99tOV+0Dn618SJkPxnHTa4o="
+typstDeps = []
+description = "You can set up style templates for writing reports, papers, and slides in Japanese. It works similarly to LaTeX"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/raygo0312/jastylest.git"
+
+[jastylest-zh."0.1.0"]
+url = "https://packages.typst.org/preview/jastylest-zh-0.1.0.tar.gz"
+hash = "sha256-WHHkRwIGWcgm7ekFuTp5BoIs5DHosiPNj+ZMx8Zo/00="
+typstDeps = [
+    "cjk-unbreak_0_1_1",
+    "pointless-size_0_1_1",
+]
+description = "Article optimized for Chinese typesetting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mike-unk/jastylest-zh.git"
+
 [jlyfish."0.1.0"]
 url = "https://packages.typst.org/preview/jlyfish-0.1.0.tar.gz"
 hash = "sha256-h7WTNYT4tPbAEF7B50fUP7oHVnNIDJxedS3CMZxcbQ4="
@@ -8984,6 +10006,16 @@ license = [
 ]
 homepage = "https://github.com/okumuralab/typst-js"
 
+[jsonpath."0.1.0"]
+url = "https://packages.typst.org/preview/jsonpath-0.1.0.tar.gz"
+hash = "sha256-bb5AQ9E6t3bM2MVCQHTJIz6VaZL2jeIkjz8Ri5DiE18="
+typstDeps = []
+description = "jsonpath extracts values from dictionary or array using a JSONPath expression as per RFC 9535, except the filter syntax is different"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/qjebbs/typst-jsonpath"
+
 [jumble."0.0.1"]
 url = "https://packages.typst.org/preview/jumble-0.0.1.tar.gz"
 hash = "sha256-GnQdiXXCTIIILynOiWgbwmmovZ+6x99IjkiGzOnzVVA="
@@ -9127,6 +10159,16 @@ license = [
     "MIT",
 ]
 
+[kiresume."0.1.17"]
+url = "https://packages.typst.org/preview/kiresume-0.1.17.tar.gz"
+hash = "sha256-/0IIJl3tUCWDYDt2aoW3HYmRodtLvpOXuVNraa3WqiA="
+typstDeps = []
+description = "A clean and customisable resume template"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/alpoi/kiresume"
+
 [klaro-ifsc-sj."0.1.0"]
 url = "https://packages.typst.org/preview/klaro-ifsc-sj-0.1.0.tar.gz"
 hash = "sha256-ib34/i22ozy0OlhXaOTX5oQn2ITQVHVLYQqBYnDGQDA="
@@ -9147,6 +10189,19 @@ license = [
 ]
 homepage = "https://git.sr.ht/~toto/karnaugh"
 
+[knowledge-key."1.0.2"]
+url = "https://packages.typst.org/preview/knowledge-key-1.0.2.tar.gz"
+hash = "sha256-ivyWQu5/o6kLeF8Elv5h60YTLw/l0QBJkAwjcPR02FY="
+typstDeps = [
+    "codelst_2_0_2",
+    "tablex_0_0_9",
+]
+description = "A compact cheat-sheet"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ngoetti/knowledge-key"
+
 [knowledge-key."1.0.1"]
 url = "https://packages.typst.org/preview/knowledge-key-1.0.1.tar.gz"
 hash = "sha256-mpbfURVxssF0aVKPvvXRWpGUK9TyuXEoz8zdnJrPKP0="
@@ -9600,6 +10655,19 @@ license = [
 ]
 homepage = "https://github.com/sebastos1/light-report-uia"
 
+[lilaq."0.3.0"]
+url = "https://packages.typst.org/preview/lilaq-0.3.0.tar.gz"
+hash = "sha256-YdAsrkapRmN/U+CE5nEoxPlwjivgTCdWH8Lm9FW75xw="
+typstDeps = [
+    "tiptoe_0_3_0",
+    "zero_0_3_3",
+]
+description = "Scientific data visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lilaq-project/lilaq"
+
 [lilaq."0.2.0"]
 url = "https://packages.typst.org/preview/lilaq-0.2.0.tar.gz"
 hash = "sha256-0wYB8LeODvJ6/ueItWAPP2D8i8ifFfpk7oR6Vp7rrWw="
@@ -9775,6 +10843,26 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[lumen."0.1.1"]
+url = "https://packages.typst.org/preview/lumen-0.1.1.tar.gz"
+hash = "sha256-mJv6jC/A4Ncnm+0BKwQuZ53e+EhuOrbRLg/lH73rWRw="
+typstDeps = []
+description = "unofficial template of the Université libre de Bruxelles thesis front cover"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/mononym/typst-ulb-phd-cover"
+
+[lumen."0.1.0"]
+url = "https://packages.typst.org/preview/lumen-0.1.0.tar.gz"
+hash = "sha256-cat+9OULmeOXdhH+2To2mZryAHA1whMZiczzs/veRB0="
+typstDeps = []
+description = "unofficial template of the Université libre de Bruxelles thesis front cover"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/mononym/typst-ulb-phd-cover"
+
 [lyceum."0.1.0"]
 url = "https://packages.typst.org/preview/lyceum-0.1.0.tar.gz"
 hash = "sha256-R9YJpG9Qh3Wfrad9kSZKLOJXMScffGX7adVigIb0mKs="
@@ -9808,6 +10896,18 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/m-jaxon"
 
+[machiatto."0.2.0"]
+url = "https://packages.typst.org/preview/machiatto-0.2.0.tar.gz"
+hash = "sha256-8Gu312IG5B9MhQoTZMhQGMS0aDtoz7W3ubkxslEKonQ="
+typstDeps = [
+    "suboutline_0_3_0",
+]
+description = "A package to help develop publications under MoKa Reads Specification"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Moka-Reads/machiatto"
+
 [machiatto."0.1.0"]
 url = "https://packages.typst.org/preview/machiatto-0.1.0.tar.gz"
 hash = "sha256-s0fYYTMIuHrHnTqBwa132FiMi5ge0ZGezEOa6t67LCI="
@@ -9912,6 +11012,27 @@ license = [
 ]
 homepage = "https://github.com/ryuryu-ymj/mannot"
 
+[mantys."1.0.2"]
+url = "https://packages.typst.org/preview/mantys-1.0.2.tar.gz"
+hash = "sha256-qa9bE5mZsYklVctoanQ3NYJ2E0Lf8yLTl5EC0+HFFo4="
+typstDeps = [
+    "codly_1_3_0",
+    "fauxreilly_0_1_1",
+    "gentle-clues_1_2_0",
+    "hydra_0_6_1",
+    "marginalia_0_1_4",
+    "octique_0_1_0",
+    "showybox_2_0_4",
+    "tidy_0_4_3",
+    "typearea_0_2_0",
+    "valkyrie_0_2_2",
+]
+description = "Helpers to build manuals for Typst packages and templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-mantys"
+
 [mantys."1.0.1"]
 url = "https://packages.typst.org/preview/mantys-1.0.1.tar.gz"
 hash = "sha256-4JVg0Z8j/k4GPIPyGGmTll5CPRbwRriPu8jJyJQysYU="
@@ -10024,9 +11145,9 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-marge"
 
-[marginalia."0.1.4"]
-url = "https://packages.typst.org/preview/marginalia-0.1.4.tar.gz"
-hash = "sha256-Z58a+K5+mGxBaRTbI6Z+e034nfJSjW4FV2tXjHqc1gk="
+[marginalia."0.2.2"]
+url = "https://packages.typst.org/preview/marginalia-0.2.2.tar.gz"
+hash = "sha256-WVRgVUXK3VK/vurr+8w0P0zf9kYoQ6PkLSI0QoLetWc="
 typstDeps = []
 description = "Configurable margin-notes and matching wide blocks"
 license = [
@@ -10034,9 +11155,9 @@ license = [
 ]
 homepage = "https://github.com/nleanba/typst-marginalia"
 
-[marginalia."0.1.3"]
-url = "https://packages.typst.org/preview/marginalia-0.1.3.tar.gz"
-hash = "sha256-c93UkMnYriR+vakF2O2r+yy1NtH6yAQAk1x/1KQER1g="
+[marginalia."0.2.1"]
+url = "https://packages.typst.org/preview/marginalia-0.2.1.tar.gz"
+hash = "sha256-sQIJVS+YdY+QZ1FzwT3AtMGuOo5Zj0bmf0D/UGlrmeA="
 typstDeps = []
 description = "Configurable margin-notes and matching wide blocks"
 license = [
@@ -10044,9 +11165,9 @@ license = [
 ]
 homepage = "https://github.com/nleanba/typst-marginalia"
 
-[marginalia."0.1.2"]
-url = "https://packages.typst.org/preview/marginalia-0.1.2.tar.gz"
-hash = "sha256-+8n5x7MLJlh9coSGMSszW4VfkLNtZcklqdxkX+4pfxU="
+[marginalia."0.2.0"]
+url = "https://packages.typst.org/preview/marginalia-0.2.0.tar.gz"
+hash = "sha256-TRB22gdgwVCS/PFqsHpkBc8Yl4t3a+eEGHVv5iRxxjQ="
 typstDeps = []
 description = "Configurable margin-notes and matching wide blocks"
 license = [
@@ -10054,9 +11175,39 @@ license = [
 ]
 homepage = "https://github.com/nleanba/typst-marginalia"
 
-[marginalia."0.1.1"]
-url = "https://packages.typst.org/preview/marginalia-0.1.1.tar.gz"
-hash = "sha256-9rQcC/u7b7VZ3kC4wjjwVeLF4/vWRmx0otWESJHwzbU="
+[marginalia."0.1.4"]
+url = "https://packages.typst.org/preview/marginalia-0.1.4.tar.gz"
+hash = "sha256-Z58a+K5+mGxBaRTbI6Z+e034nfJSjW4FV2tXjHqc1gk="
+typstDeps = []
+description = "Configurable margin-notes and matching wide blocks"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-marginalia"
+
+[marginalia."0.1.3"]
+url = "https://packages.typst.org/preview/marginalia-0.1.3.tar.gz"
+hash = "sha256-c93UkMnYriR+vakF2O2r+yy1NtH6yAQAk1x/1KQER1g="
+typstDeps = []
+description = "Configurable margin-notes and matching wide blocks"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-marginalia"
+
+[marginalia."0.1.2"]
+url = "https://packages.typst.org/preview/marginalia-0.1.2.tar.gz"
+hash = "sha256-+8n5x7MLJlh9coSGMSszW4VfkLNtZcklqdxkX+4pfxU="
+typstDeps = []
+description = "Configurable margin-notes and matching wide blocks"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-marginalia"
+
+[marginalia."0.1.1"]
+url = "https://packages.typst.org/preview/marginalia-0.1.1.tar.gz"
+hash = "sha256-9rQcC/u7b7VZ3kC4wjjwVeLF4/vWRmx0otWESJHwzbU="
 typstDeps = []
 description = "Configurable margin-notes and matching wide blocks"
 license = [
@@ -10098,6 +11249,16 @@ license = [
 ]
 homepage = "https://github.com/cskeeters/typst-markly"
 
+[matador."0.1.0"]
+url = "https://packages.typst.org/preview/matador-0.1.0.tar.gz"
+hash = "sha256-Bh8ffOsuxYAV9WzqP6T4fw1WBCsA0d6i8QAFDyRrkV0="
+typstDeps = []
+description = "Parser for .mat files"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AcqRel/matador"
+
 [matset."0.1.0"]
 url = "https://packages.typst.org/preview/matset-0.1.0.tar.gz"
 hash = "sha256-PXzwRXLAH98V2L6TR/Y+9UZRgXxs4vKgXm1ciYZ7UCM="
@@ -10108,6 +11269,19 @@ license = [
 ]
 homepage = "https://github.com/OptimisticPeach/matset"
 
+[may."0.0.1"]
+url = "https://packages.typst.org/preview/may-0.0.1.tar.gz"
+hash = "sha256-wntZIT9ENZKZx4Vs50b6LrH6DGI7ZGQEpoQiF/P+XFk="
+typstDeps = [
+    "physica_0_9_5",
+    "wrap-it_0_1_1",
+]
+description = "A simple and elegant document template for multiple daily tasks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carlos-Mero/may"
+
 [mcm-scaffold."0.2.0"]
 url = "https://packages.typst.org/preview/mcm-scaffold-0.2.0.tar.gz"
 hash = "sha256-4KSCC7XlZi9eJGm71Ui+dxDFKqkIcl1QYt0CfGXxSgg="
@@ -10394,6 +11568,30 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/min-article"
 
+[min-book."1.0.0"]
+url = "https://packages.typst.org/preview/min-book-1.0.0.tar.gz"
+hash = "sha256-mw88Ui43I5pufLM8Uwvtjsd8J9kgwnCubg1iP3AFBCo="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "Simple and complete books without introducing new syntax"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/min-book"
+
+[min-book."0.1.1"]
+url = "https://packages.typst.org/preview/min-book-0.1.1.tar.gz"
+hash = "sha256-kLz6yxShVF+lp+ib5T3JQcLshJ3h8QYl+RmyeJ4vVio="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "Simple and complete books without introducing new syntax"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/min-book"
+
 [min-book."0.1.0"]
 url = "https://packages.typst.org/preview/min-book-0.1.0.tar.gz"
 hash = "sha256-pBfBF7HPoSj4k0fxv4FA0tA3jRiaKnGr5Bzy+BDxcJw="
@@ -10565,6 +11763,18 @@ license = [
 ]
 homepage = "https://github.com/flavio20002/typst-presentation-minimal-template"
 
+[minimal-thesis-luebeck."0.4.0"]
+url = "https://packages.typst.org/preview/minimal-thesis-luebeck-0.4.0.tar.gz"
+hash = "sha256-p/r2Jf0T+64MEtL6oMSXo1lfeQgsGQe9iMOXYYtgRss="
+typstDeps = [
+    "abbr_0_2_3",
+]
+description = "A minimalistic template for writing a thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fhemstra/minimal-thesis-luebeck"
+
 [minimal-thesis-luebeck."0.3.0"]
 url = "https://packages.typst.org/preview/minimal-thesis-luebeck-0.3.0.tar.gz"
 hash = "sha256-wnkoejwmSwl2Xy+Lca3QHOL9ng6vZ7sCoQ/T/obZRw8="
@@ -11285,6 +12495,16 @@ license = [
 ]
 homepage = "https://github.com/MrToWy/hsh-thesis"
 
+[modern-iu-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.1.tar.gz"
+hash = "sha256-2ki23KYifJMk0zCVnFTu/KlJsmo5LeOT8UoCeuecsdQ="
+typstDeps = []
+description = "Modern Typst thesis template for Indiana University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bojohnson5/modern-iu-thesis"
+
 [modern-iu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.0.tar.gz"
 hash = "sha256-xda/9KVnb8I0ob1mZMChzqEBw7uBoaUGTwdhFujeV5k="
@@ -11401,6 +12621,18 @@ license = [
 ]
 homepage = "https://github.com/nju-lug/modern-nju-thesis"
 
+[modern-ovgu-fma-polylux."0.2.0"]
+url = "https://packages.typst.org/preview/modern-ovgu-fma-polylux-0.2.0.tar.gz"
+hash = "sha256-AE77lJp+tAOPHWV2eN+nRgpCA8wm4rEBJJ4a0mb79hA="
+typstDeps = [
+    "ez-today_0_3_0",
+    "polylux_0_4_0",
+]
+description = "Unofficial template for creating presentations with Polylux in the style of the Faculty of Mathematics at the Otto-von-Guericke-University Magdeburg"
+license = [
+    "MIT",
+]
+
 [modern-ovgu-fma-polylux."0.1.0"]
 url = "https://packages.typst.org/preview/modern-ovgu-fma-polylux-0.1.0.tar.gz"
 hash = "sha256-lNkmssNGU3A+07AyaRzY1oHn253I+xRKX59IJWkgf1s="
@@ -11571,6 +12803,63 @@ license = [
 ]
 homepage = "https://github.com/XY-cpp/typst-shu-thesis"
 
+[modern-sjtu-thesis."0.4.1"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.4.1.tar.gz"
+hash = "sha256-syG66QD8d+MNFNfmvhFHDU3OhvySr/Mk/+IWOfj8F9Y="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "cuti_0_3_0",
+    "equate_0_3_2",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "lilaq_0_3_0",
+    "lovelace_0_3_0",
+    "numbly_0_1_0",
+    "suiji_0_4_0",
+    "theorion_0_3_3",
+    "unify_0_7_1",
+    "wordometer_0_1_4",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
+
+[modern-sjtu-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.4.0.tar.gz"
+hash = "sha256-6+G9VfP5baTLTuc6TZtsXzCkwjLpfvG7qVIxeUqqcNs="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_3_0",
+    "numbly_0_1_0",
+    "wordometer_0_1_4",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
+
+[modern-sjtu-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.3.0.tar.gz"
+hash = "sha256-FEgTSjR/f9ZOzhq3JPjZJMNROUYHm5pTUfRzCrExSX0="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.2.2.tar.gz"
 hash = "sha256-B3FDybHWM5G2cKeBQefMExVcYf4b2yc/gff5GfcWc6M="
@@ -11764,6 +13053,18 @@ license = [
 ]
 homepage = "https://gitlab.com/sysu-gitlab/thesis-template/better-thesis"
 
+[modern-sysu-touying."0.1.0"]
+url = "https://packages.typst.org/preview/modern-sysu-touying-0.1.0.tar.gz"
+hash = "sha256-LRp4xjm4wtyKf5fCfZtQJN6dPyi/QakdEIUwk1ic/iA="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "中山大学幻灯片 Typst 模板，A Typst template for SYSU presentation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sysu/modern-sysu-touying"
+
 [modern-szu-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-szu-thesis-0.4.0.tar.gz"
 hash = "sha256-Tz3zDaCYNfLGuzSSdTnrkV+pX/uo/MPGSGwfFiPlKEg="
@@ -11851,6 +13152,38 @@ license = [
     "MIT",
 ]
 
+[modern-uit-thesis."0.1.6"]
+url = "https://packages.typst.org/preview/modern-uit-thesis-0.1.6.tar.gz"
+hash = "sha256-UyFBhs7rQwHYED4sV3Tnb+vqtq3ZDADn42Tu9qF4q+c="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+    "glossarium_0_5_6",
+    "physica_0_9_5",
+    "subpar_0_2_2",
+]
+description = "A Modern Thesis Template in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mrtz-j/typst-thesis-template"
+
+[modern-uit-thesis."0.1.5"]
+url = "https://packages.typst.org/preview/modern-uit-thesis-0.1.5.tar.gz"
+hash = "sha256-p4oGYHf/Dd84CPWeEFOv5odM6tBOGORH9uo9Ju5efEg="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+    "glossarium_0_5_6",
+    "physica_0_9_5",
+    "subpar_0_2_2",
+]
+description = "A Modern Thesis Template in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mrtz-j/typst-thesis-template"
+
 [modern-uit-thesis."0.1.4"]
 url = "https://packages.typst.org/preview/modern-uit-thesis-0.1.4.tar.gz"
 hash = "sha256-dmsNjOD9kf4PHggxX0r1Dzfra9h9T7EmzuIYG1T3ggM="
@@ -12001,6 +13334,20 @@ license = [
 ]
 homepage = "https://github.com/alex289/whs-typst-templates"
 
+[modern-whs-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/modern-whs-thesis-0.4.0.tar.gz"
+hash = "sha256-IxuvqGXy51u0arHU41KRhqlL9UjxhWDWIUJv+tdnPjU="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "glossarium_0_5_6",
+]
+description = "Thesis template for Westfälische Hochschule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex289/whs-typst-templates"
+
 [modern-whs-thesis."0.3.1"]
 url = "https://packages.typst.org/preview/modern-whs-thesis-0.3.1.tar.gz"
 hash = "sha256-QSMYNkM04foBaZFI9Hd+tr6GrzhiHYKo4Fz6LLyTH+E="
@@ -12057,6 +13404,22 @@ license = [
 ]
 homepage = "https://github.com/alex289/whs-typst-templates"
 
+[modern-xmu-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/modern-xmu-thesis-0.2.1.tar.gz"
+hash = "sha256-Vb4HmFiK9iAsCKydWL286nxT0KVkr/YJnAyRXWbI+ok="
+typstDeps = [
+    "hydra_0_6_1",
+    "i-figured_0_2_4",
+    "metalogo_1_2_0",
+    "numbly_0_1_0",
+    "zebraw_0_5_4",
+]
+description = "厦门大学学位论文模板。Modern Xiamen University Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPCesia/modern-xmu-thesis"
+
 [modern-xmu-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/modern-xmu-thesis-0.2.0.tar.gz"
 hash = "sha256-QbqWVtg0BHuOndNyfgAWxv4XLqeb4Bqcn0oLHUXCRXo="
@@ -12326,6 +13689,18 @@ license = [
 ]
 homepage = "https://github.com/RubixDev/typst-name-it"
 
+[nassi."0.1.4"]
+url = "https://packages.typst.org/preview/nassi-0.1.4.tar.gz"
+hash = "sha256-E6zQAwAE13Ahj+6zYOWmCY4C/zokoff/lqiyDw5PdDQ="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "Draw Nassi-Shneiderman diagrams (Struktogramme) with Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-nassi"
+
 [nassi."0.1.2"]
 url = "https://packages.typst.org/preview/nassi-0.1.2.tar.gz"
 hash = "sha256-4I3NUThdU/rDPz2yUd6XJ+7gHUBWuOCBwcG5Dg870fE="
@@ -12382,6 +13757,18 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-cv."0.1.0"]
+url = "https://packages.typst.org/preview/neat-cv-0.1.0.tar.gz"
+hash = "sha256-dyv9Doh1uUSSzRLKOvVSZDkv0uLL4OmiJLbPpG79XvI="
+typstDeps = [
+    "fontawesome_0_5_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
 [neoplot."0.0.3"]
 url = "https://packages.typst.org/preview/neoplot-0.0.3.tar.gz"
 hash = "sha256-zkXZL1Ed9oBVGiuS+pMrT94XFmAFVBIHxdOa6NePXj4="
@@ -12412,6 +13799,19 @@ license = [
 ]
 homepage = "https://github.com/KNnut/neoplot"
 
+[nifty-ntnu-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/nifty-ntnu-thesis-0.1.3.tar.gz"
+hash = "sha256-GU/OcgxTdR4WgoOs6Sa9cmLT0emtGyci2dkhFXSViRg="
+typstDeps = [
+    "physica_0_9_5",
+    "subpar_0_2_2",
+]
+description = "An NTNU thesis template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/saimnaveediqbal/thesis-NTNU-typst"
+
 [nifty-ntnu-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/nifty-ntnu-thesis-0.1.2.tar.gz"
 hash = "sha256-DGdb13aNzB6gB1x9icpxgcZgPnnC1oQXl0vhjwNedkc="
@@ -12451,6 +13851,16 @@ license = [
 ]
 homepage = "https://github.com/saimnaveediqbal/thesis-NTNU-typst"
 
+[niram-css."0.1.0"]
+url = "https://packages.typst.org/preview/niram-css-0.1.0.tar.gz"
+hash = "sha256-PHcYJreCtl76p9OOPEGQlZ1IZV650rJAOvQnONFoFc4="
+typstDeps = []
+description = "Allows CSS named colors to be used directly in a Typst document"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/niram-css"
+
 [nonsense."0.1.0"]
 url = "https://packages.typst.org/preview/nonsense-0.1.0.tar.gz"
 hash = "sha256-MhY+xzfZ3HcdEd7NFVOIeGoip9+xZBTP4qt+Jo12lI4="
@@ -12498,6 +13908,18 @@ license = [
     "MIT-0",
 ]
 
+[not-tudabeamer-2023."0.2.1"]
+url = "https://packages.typst.org/preview/not-tudabeamer-2023-0.2.1.tar.gz"
+hash = "sha256-C5z3j36KCa8n+3DCVSZ73BEnCGLeA+OnvQ+797tgdHE="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Not the TU Darmstadt Beamer 2023 template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JeyRunner/tuda-typst-templates"
+
 [not-tudabeamer-2023."0.2.0"]
 url = "https://packages.typst.org/preview/not-tudabeamer-2023-0.2.0.tar.gz"
 hash = "sha256-ypfYI9XO11k8I7HIivpA/4M7L/cVmMyQaqVjRpC3V+k="
@@ -12797,6 +14219,16 @@ license = [
 ]
 homepage = "https://github.com/baptiste/nup"
 
+[nutshell."0.1.0"]
+url = "https://packages.typst.org/preview/nutshell-0.1.0.tar.gz"
+hash = "sha256-TXCxBWkva9PL3lDAkSRj8vObQtgeWtZOxRu6gSsXos4="
+typstDeps = []
+description = "Template for promotional postcards"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/baptiste/nutshell"
+
 [oasis-align."0.2.0"]
 url = "https://packages.typst.org/preview/oasis-align-0.2.0.tar.gz"
 hash = "sha256-XB8YyrcSP3+jHSik+aE8JybL8Pncju/2MKW3MC85TTA="
@@ -13047,6 +14479,20 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-ori"
 
+[ostfriesen-layout."0.1.0"]
+url = "https://packages.typst.org/preview/ostfriesen-layout-0.1.0.tar.gz"
+hash = "sha256-LjQb2C6xpIBvOMPhgr3bXmmJrPggk/wB7YNDsgSCAR0="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "glossarium_0_5_6",
+]
+description = "A clean, professional template for academic writing at University of Applied Sciences Emden/Leer"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TobiBeh/HS-Emden-Leer-Typst-Template"
+
 [ourchat."0.1.0"]
 url = "https://packages.typst.org/preview/ourchat-0.1.0.tar.gz"
 hash = "sha256-2fY2FGTSaUD9HDdI1A3SSD20l0nKQKUzcc99z03/deg="
@@ -13151,6 +14597,28 @@ license = [
 ]
 homepage = "https://gitlab.com/doggobit/typst-owlbear"
 
+[oxifmt."1.0.0"]
+url = "https://packages.typst.org/preview/oxifmt-1.0.0.tar.gz"
+hash = "sha256-RtGKdyiX2kJbUjChPohSGNeYOKVlI2VM0k1uFaEqDC8="
+typstDeps = []
+description = "Convenient Rust-like string formatting in Typst"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/PgBiel/typst-oxifmt"
+
+[oxifmt."0.3.0"]
+url = "https://packages.typst.org/preview/oxifmt-0.3.0.tar.gz"
+hash = "sha256-Kwu3MbIbmYPNBAYXMgCrgN10OJj6NlFGBdr3nNswQTw="
+typstDeps = []
+description = "Convenient Rust-like string formatting in Typst"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/PgBiel/typst-oxifmt"
+
 [oxifmt."0.2.1"]
 url = "https://packages.typst.org/preview/oxifmt-0.2.1.tar.gz"
 hash = "sha256-Cl6Y34d3fi6aB07HIk4zsyy0ucHgWCId0yMVxE4DnWw="
@@ -13185,8 +14653,34 @@ license = [
 ]
 homepage = "https://github.com/TJ-CSCCG/tongji-undergrad-thesis-typst.git"
 
-[parcio-thesis."0.2.2"]
-url = "https://packages.typst.org/preview/parcio-thesis-0.2.2.tar.gz"
+[parcio-slides."0.1.1"]
+url = "https://packages.typst.org/preview/parcio-slides-0.1.1.tar.gz"
+hash = "sha256-iOXl+QEOSLYkGNzbHDVckikJGSLV4z/6f+625Gmwmfg="
+typstDeps = [
+    "polylux_0_4_0",
+    "subpar_0_2_2",
+]
+description = "A simple polylux slide templated based on the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/parcio-typst/"
+
+[parcio-slides."0.1.0"]
+url = "https://packages.typst.org/preview/parcio-slides-0.1.0.tar.gz"
+hash = "sha256-5lrqzovCG9VjDVw9zHP8RDX2vWm0ad6ngGc7EY1zqZY="
+typstDeps = [
+    "polylux_0_4_0",
+    "subpar_0_2_2",
+]
+description = "A simple polylux slide templated based on the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/parcio-typst/"
+
+[parcio-thesis."0.2.2"]
+url = "https://packages.typst.org/preview/parcio-thesis-0.2.2.tar.gz"
 hash = "sha256-xcHPtq+d6hpGlMfP74XK5mokzp+lFtFDgEC2FPBu1FI="
 typstDeps = [
     "drafting_0_2_2",
@@ -13269,6 +14763,40 @@ license = [
 ]
 homepage = "https://github.com/QuadnucYard/pavemat"
 
+[payqr-swiss."0.2.0"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.2.0.tar.gz"
+hash = "sha256-AnkmEdX5z32FapkNuC1oLK3oRH2E1jkZ62hFhipTji4="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
+[payqr-swiss."0.1.0"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.1.0.tar.gz"
+hash = "sha256-AJ+gLUb/LAZHF/A6bxrlsD/xSfsOrToeojfyGJX7og8="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
+[peace-of-posters."0.5.6"]
+url = "https://packages.typst.org/preview/peace-of-posters-0.5.6.tar.gz"
+hash = "sha256-oFZwuAptnhscrFLeJ3cjaZsIs1gbAMrxjkxKwwoMGmg="
+typstDeps = []
+description = "Create scientific posters in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jonaspleyer/peace-of-posters"
+
 [peace-of-posters."0.5.5"]
 url = "https://packages.typst.org/preview/peace-of-posters-0.5.5.tar.gz"
 hash = "sha256-oLMQpulSwmXj7cqW+7t1ABFR2+dUGLg8PaIj+/9DIlc="
@@ -13359,6 +14887,18 @@ license = [
 ]
 homepage = "https://github.com/jonaspleyer/peace-of-posters"
 
+[percencode."0.1.0"]
+url = "https://packages.typst.org/preview/percencode-0.1.0.tar.gz"
+hash = "sha256-uMSxUuO2bjAWwr8SQ+8jQIA4J/F0TetNAHr/MUYeqIE="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Work with percent-encoding used by web browsers to encode URLs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Servostar/typst-percencode"
+
 [pesha."0.4.0"]
 url = "https://packages.typst.org/preview/pesha-0.4.0.tar.gz"
 hash = "sha256-IsYeDU+O7e4KSTl9+nWJiyRgki3QikYJdoDhZF3kYBQ="
@@ -13774,6 +15314,26 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[pleast."0.3.0"]
+url = "https://packages.typst.org/preview/pleast-0.3.0.tar.gz"
+hash = "sha256-KtfRh4AI/3LKEqv+nbIK5pMRUtxP6+cZMys9EHqBo7o="
+typstDeps = []
+description = "Parse XML files in Property List format (abbreviated as plist, used for .tmTheme files"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPCesia/plist-typ"
+
+[pleast."0.2.0"]
+url = "https://packages.typst.org/preview/pleast-0.2.0.tar.gz"
+hash = "sha256-pe4mtTKEzY1xs6R3Xk0vdFYkVrYnSgeNr3VS18ilp6E="
+typstDeps = []
+description = "A package to parse Plist XML file"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPCesia/plist-typ"
+
 [plotst."0.2.0"]
 url = "https://packages.typst.org/preview/plotst-0.2.0.tar.gz"
 hash = "sha256-lhJCU7Hv/+uEsi123qWCX29InyoR4N0EAkhoQ/NyX1I="
@@ -13796,6 +15356,18 @@ license = [
 ]
 homepage = "https://github.com/Pegacraft/typst-plotting"
 
+[plotsy-3d."0.2.0"]
+url = "https://packages.typst.org/preview/plotsy-3d-0.2.0.tar.gz"
+hash = "sha256-msL0DxwCBbdTKp7lSfqGCcjGD0PGjIA8GIgJOJaNZO0="
+typstDeps = [
+    "cetz_0_3_1",
+]
+description = "3D plotting for surfaces and parametric equations using CeTZ similar to pgfplots for LaTeX"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/misskacie/plotsy-3d"
+
 [plotsy-3d."0.1.0"]
 url = "https://packages.typst.org/preview/plotsy-3d-0.1.0.tar.gz"
 hash = "sha256-17Rieur86RP4fCScePso93SPQ1ex3kWgw0z1SfKpz9c="
@@ -13878,6 +15450,16 @@ license = [
 ]
 homepage = "https://github.com/dangh3014/postercise/"
 
+[preprintx."0.1.0"]
+url = "https://packages.typst.org/preview/preprintx-0.1.0.tar.gz"
+hash = "sha256-BiNhERcjuSbBkT53vlGAaBEfdMo/u0shTLRQMfgoyPw="
+typstDeps = []
+description = "A two-column preprint layout, inspired by HenriquesLab bioRxiv template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jskaza/preprintx"
+
 [prequery."0.1.0"]
 url = "https://packages.typst.org/preview/prequery-0.1.0.tar.gz"
 hash = "sha256-SgjfD/wSGavgRWXSG2iG+bu+4pBuf76a1oFYQyQkN7o="
@@ -13891,6 +15473,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.1.0"]
+url = "https://packages.typst.org/preview/presentate-0.1.0.tar.gz"
+hash = "sha256-NyXpTM7rkHImpJ15UeQA1tiSIK6nTQDb33w1XDO4QOQ="
+typstDeps = []
+description = "A package to create slides with ease"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [prismath."0.1.0"]
 url = "https://packages.typst.org/preview/prismath-0.1.0.tar.gz"
 hash = "sha256-O7PaP1OUcba6j5MBMOmggdPAQDsQkJT5O8RgjP6qfjs="
@@ -13964,9 +15556,9 @@ homepage = "https://github.com/Jac-Zac/project-isi-zac.git"
 
 [prooftrees."0.1.0"]
 url = "https://packages.typst.org/preview/prooftrees-0.1.0.tar.gz"
-hash = "sha256-zhnOWUavOqMh3/s8CPIyw5uoX8QslITQJ81zL6WuTaI="
+hash = "sha256-ZT9zOgl/6lXC9NIUTV7Rzl57pZbS3WROx4fQlBmALcQ="
 typstDeps = []
-description = "Proof trees for natural deduction and type theories"
+description = "[Deprecated in favour of `curryst`; this package is no longer maintained.] Proof trees for natural deduction and type theories"
 license = [
     "MIT",
 ]
@@ -14022,6 +15614,45 @@ license = [
 ]
 homepage = "https://github.com/curvenote/pubmatter"
 
+[pull-eh."0.1.0"]
+url = "https://packages.typst.org/preview/pull-eh-0.1.0.tar.gz"
+hash = "sha256-E6U+SrfTA0IZKkyjn34ZWHR4hh+RZqG+EmsVpw1o7w4="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "Visualize pulleys with Typst and CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SillyFreak/typst-pull-eh"
+
+[put-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/put-thesis-0.1.0.tar.gz"
+hash = "sha256-Nn8aU2St0npCGfgopTzGtBrjKNHl0VfrNokWTlg7qe8="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "headcount_0_1_0",
+    "hydra_0_6_0",
+    "linguify_0_4_2",
+]
+description = "An official thesis template for Poznań University of Technology"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/RoyalDonkey/put-thesis-typst"
+
+[pyrunner."0.3.0"]
+url = "https://packages.typst.org/preview/pyrunner-0.3.0.tar.gz"
+hash = "sha256-i9VwZFNKrgtIx7dCvNvE+EDoRNoH5Pfdv918w9iEC88="
+typstDeps = []
+description = "Run python code in typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/peng1999/typst-pyrunner"
+
 [pyrunner."0.2.0"]
 url = "https://packages.typst.org/preview/pyrunner-0.2.0.tar.gz"
 hash = "sha256-0GxKr26m/vztKBqumqgvy1hprOJUoP62vVJ777TcHqk="
@@ -14064,6 +15695,106 @@ license = [
 ]
 homepage = "https://github.com/nzy1997/qec-thrust"
 
+[qooklet."0.6.0"]
+url = "https://packages.typst.org/preview/qooklet-0.6.0.tar.gz"
+hash = "sha256-CMs9EV6tZnxPSZEV5SbToEr9VONkB+I3HKiTYWU/z5U="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "hydra_0_6_1",
+    "physica_0_9_5",
+    "theorion_0_3_3",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
+[qooklet."0.5.2"]
+url = "https://packages.typst.org/preview/qooklet-0.5.2.tar.gz"
+hash = "sha256-g7WJgO0qc0fjdGlLLpae7N8jWLU0SpgenZ1WxoyLjbw="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "hydra_0_6_1",
+    "physica_0_9_5",
+    "theorion_0_3_3",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
+[qooklet."0.5.1"]
+url = "https://packages.typst.org/preview/qooklet-0.5.1.tar.gz"
+hash = "sha256-hnX7y7ZmW09JAzvSliXPZssa8cRss7VUZesdvwiXBnc="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "hydra_0_6_1",
+    "physica_0_9_5",
+    "theorion_0_3_3",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
+[qooklet."0.5.0"]
+url = "https://packages.typst.org/preview/qooklet-0.5.0.tar.gz"
+hash = "sha256-M8Fxatwlq9kRLSfthzvGfQ2EkxZfroeyqxaICsyaefE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "hydra_0_6_1",
+    "physica_0_9_5",
+    "theorion_0_3_3",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
+[qooklet."0.3.0"]
+url = "https://packages.typst.org/preview/qooklet-0.3.0.tar.gz"
+hash = "sha256-N+3tkV/3Hpyxn5xeTMTMQ0KaGxvuBsDZ+Zv64SThRbs="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "hydra_0_6_1",
+    "physica_0_9_5",
+    "theorion_0_3_3",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
+[qooklet."0.2.1"]
+url = "https://packages.typst.org/preview/qooklet-0.2.1.tar.gz"
+hash = "sha256-vfWm02WckgbwvopZ40wacv3qUNw3CYYmIIRjym5PC7g="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "ctheorems_1_1_3",
+    "gentle-clues_1_2_0",
+    "hydra_0_6_1",
+    "linguify_0_4_2",
+    "physica_0_9_5",
+    "rexllent_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/qooklet.git"
+
 [qooklet."0.2.0"]
 url = "https://packages.typst.org/preview/qooklet-0.2.0.tar.gz"
 hash = "sha256-Xm7VotkOaceLlLhnXad2CpK1mXFw1pohkGz/KE2cu/I="
@@ -14201,6 +15932,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-quick-maths"
 
+[quick-minutes."1.2.2"]
+url = "https://packages.typst.org/preview/quick-minutes-1.2.2.tar.gz"
+hash = "sha256-NsOuTyN+KzMAP3D++vSe1ZmCGhx9fY2mFpYjLYs4Hd8="
+typstDeps = []
+description = "A typst template for the keeping of minutes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lypsilonx/quick-minutes"
+
 [quick-minutes."1.2.1"]
 url = "https://packages.typst.org/preview/quick-minutes-1.2.1.tar.gz"
 hash = "sha256-BME8A8VAEtGCCl7CYHzZPVqtMfr+M8qJNuEIuG6BkcI="
@@ -14297,6 +16038,26 @@ license = [
 ]
 homepage = "https://github.com/artomweb/Quick-Sip-Typst-Template"
 
+[quill."0.7.1"]
+url = "https://packages.typst.org/preview/quill-0.7.1.tar.gz"
+hash = "sha256-KNnmvvamKnCEGxTI6mytLk4D/Ntse1ethrP4ey6MlyM="
+typstDeps = []
+description = "Effortlessly create quantum circuit diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/quill"
+
+[quill."0.7.0"]
+url = "https://packages.typst.org/preview/quill-0.7.0.tar.gz"
+hash = "sha256-bqdOGdZrQ/eGKgzBT+wfRBxBLCctqJWT4jDf7KrixLI="
+typstDeps = []
+description = "Effortlessly create quantum circuit diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/quill"
+
 [quill."0.6.1"]
 url = "https://packages.typst.org/preview/quill-0.6.1.tar.gz"
 hash = "sha256-BKA/RXWfCbVQFzgAbh+n/xeKKMoPe5ut3jGcNPOCoF4="
@@ -14479,6 +16240,26 @@ license = [
 ]
 homepage = "https://github.com/fky2015/resume-ng-typst"
 
+[rexllent."0.3.3"]
+url = "https://packages.typst.org/preview/rexllent-0.3.3.tar.gz"
+hash = "sha256-XIkYNdCwH8R1ZuLb6fwz+CRMBltqjI81qPKlHAnSqQY="
+typstDeps = []
+description = "Parsing xlsx file into a typst table, powered by wasm"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-rexllent"
+
+[rexllent."0.3.2"]
+url = "https://packages.typst.org/preview/rexllent-0.3.2.tar.gz"
+hash = "sha256-KDvATCEImn3mEDYJt+8jKTqEvKPm7TrRoQpBlE5mJYc="
+typstDeps = []
+description = "Parsing xlsx file into a typst table, powered by wasm"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-rexllent"
+
 [rexllent."0.3.1"]
 url = "https://packages.typst.org/preview/rexllent-0.3.1.tar.gz"
 hash = "sha256-wV8Y6ZGp9jNuHBI0S4nB0KoYlD8G6oMcTmQMjDRqx08="
@@ -14625,6 +16406,22 @@ license = [
 ]
 homepage = "https://github.com/ThatOneCalculator/riesketcher"
 
+[rivet."0.3.0"]
+url = "https://packages.typst.org/preview/rivet-0.3.0.tar.gz"
+hash = "sha256-NywqmI2hFitxofTiILr0DijDaK8AUbC3xV8kK+OyyNA="
+typstDeps = [
+    "cetz_0_3_4",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "showybox_2_0_4",
+    "tidy_0_4_2",
+]
+description = "Register / Instruction Visualizer & Explainer Tool with Typst, using CeTZ"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://git.kb28.ch/HEL/rivet-typst"
+
 [rivet."0.2.0"]
 url = "https://packages.typst.org/preview/rivet-0.2.0.tar.gz"
 hash = "sha256-AL+aUPYNqb4vxLgAXFBFHzxjbL8epNojCbLqNOMtxfg="
@@ -14669,6 +16466,16 @@ license = [
 ]
 homepage = "https://github.com/mkpoli/roremu"
 
+[rose-pine."0.2.1"]
+url = "https://packages.typst.org/preview/rose-pine-0.2.1.tar.gz"
+hash = "sha256-qd9BYhYkVbR1aRb4t2r+WR9y7pCM1pgEMawU8Dgz/IQ="
+typstDeps = []
+description = "Soho vibes for Typst in a form of easily applicable theme"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rose-pine/typst"
+
 [rose-pine."0.2.0"]
 url = "https://packages.typst.org/preview/rose-pine-0.2.0.tar.gz"
 hash = "sha256-TZxAE4goAIvlGNixDaIdCL7GkLyP9XZH8/EZYLfcvNY="
@@ -14689,6 +16496,72 @@ license = [
 ]
 homepage = "https://github.com/rose-pine/typst"
 
+[rowmantic."0.3.0"]
+url = "https://packages.typst.org/preview/rowmantic-0.3.0.tar.gz"
+hash = "sha256-CXibQEKW5URyH/xA0r7gZWbNB4l6CvK7oxnFJ9wvIHs="
+typstDeps = []
+description = "Define tables row-wise, with inline separators between cells"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/typst-community/rowmantic"
+
+[rowmantic."0.2.0"]
+url = "https://packages.typst.org/preview/rowmantic-0.2.0.tar.gz"
+hash = "sha256-9u6QhXZwIMrmdVZL4JxifOKha89Wkz+J1dtDLh3XlBI="
+typstDeps = []
+description = "Define tables row by row with inline separators between cells"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/typst-community/rowmantic"
+
+[rowmantic."0.1.1"]
+url = "https://packages.typst.org/preview/rowmantic-0.1.1.tar.gz"
+hash = "sha256-fYxyMtHS9bwaGTcIaToQ8Wlqcm7dJHFVY7AlMzvgIOg="
+typstDeps = []
+description = "Define tables row by row with inline separators between cells"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/typst-community/rowmantic"
+
+[rowmantic."0.1.0"]
+url = "https://packages.typst.org/preview/rowmantic-0.1.0.tar.gz"
+hash = "sha256-qR8+PFSNNOIBsfaYplhUl3Lcs9BMwfFeaDUJRgxILGc="
+typstDeps = []
+description = "Define tables row by row with inline separators between cells"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/typst-community/rowmantic"
+
+[rubber-article."0.4.2"]
+url = "https://packages.typst.org/preview/rubber-article-0.4.2.tar.gz"
+hash = "sha256-eJ/R0evHL162/vEvn5wpbLzXMKhyqQGVtf7DpN+4yrE="
+typstDeps = [
+    "hydra_0_6_1",
+    "pillar_0_3_1",
+]
+description = "A simple template recreating the look of the classic LaTeX article"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/npikall/rubber-article.git"
+
+[rubber-article."0.4.1"]
+url = "https://packages.typst.org/preview/rubber-article-0.4.1.tar.gz"
+hash = "sha256-MPJ4rKAMLaH+Qze2Vv2h++/Q9CPwcUv9UFK3dFT//rE="
+typstDeps = [
+    "hydra_0_6_1",
+    "pillar_0_3_1",
+]
+description = "A simple template recreating the look of the classic LaTeX article"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/npikall/rubber-article.git"
+
 [rubber-article."0.4.0"]
 url = "https://packages.typst.org/preview/rubber-article-0.4.0.tar.gz"
 hash = "sha256-W46qCE7HDZP24FlojvjiHu6Epxz5JEdJn43kbeVIjVE="
@@ -14936,6 +16809,86 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.15.2"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.15.2.tar.gz"
+hash = "sha256-YLv4e/VxeKpS7TWRor4LMKmMd6u/UOpbxzzMkV5yIXk="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.15.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.15.0.tar.gz"
+hash = "sha256-NY9qz8HYou4gfg7SKpV2D27PWLE1Z1eufiAnWAbylpQ="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.14.3"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.14.3.tar.gz"
+hash = "sha256-ok9/0+pZFCicnC5cmXpg1mBDyyLQmix2G2KRuFdFBNg="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.14.2"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.14.2.tar.gz"
+hash = "sha256-xLW/mCnBJSXMVkVzuK+XshEiO2Pfq/JFml+lJSfIt/o="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.14.1"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.14.1.tar.gz"
+hash = "sha256-14c0PsAHoQAGG+w9pSkOyhdNQrwAALTFRgLEJpX47yU="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.14.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.14.0.tar.gz"
+hash = "sha256-9D6FLvc181AxSrsCTU3jAnF6A3IFmXbupofzz6l0aec="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.13.2"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.13.2.tar.gz"
+hash = "sha256-FiRrI9Vp+s3uAnlXmedGxC5wO+8F6eJW5n+IpM4b1dw="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.12.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.12.0.tar.gz"
+hash = "sha256-CEciksfgZa5orVBvZoWn8ALZLTZszSJ4i5chvjCvX9g="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.11.2"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.11.2.tar.gz"
 hash = "sha256-bpRIcwvCbyemi5NSl5lHUh6yddUzFW0WozSBvTYdleA="
@@ -15066,6 +17019,30 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scribe."0.2.0"]
+url = "https://packages.typst.org/preview/scribe-0.2.0.tar.gz"
+hash = "sha256-5kQWPcdwjplT624kYo5QTNX6efEkN0SGWCMgGZSRS4k="
+typstDeps = [
+    "quick-maths_0_2_1",
+]
+description = "Write math in ascii notation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lentilus/typst-scribe"
+
+[scribe."0.1.0"]
+url = "https://packages.typst.org/preview/scribe-0.1.0.tar.gz"
+hash = "sha256-nonWFT+tqdsRF+eWMP7Lu3oeJsiW6pvKGaaOhOusm0E="
+typstDeps = [
+    "quick-maths_0_2_0",
+]
+description = "Write math in ascii notation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lentilus/typst-scribe"
+
 [scripst."1.1.1"]
 url = "https://packages.typst.org/preview/scripst-1.1.1.tar.gz"
 hash = "sha256-N9u+c35SB4NJjczmPQ1OZuCiBXkpXuDuDj/FyS0+WiU="
@@ -15142,6 +17119,23 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-exp-report"
 
+[sdu-touying-simpl."0.3.1"]
+url = "https://packages.typst.org/preview/sdu-touying-simpl-0.3.1.tar.gz"
+hash = "sha256-3QSKmhYF1Qj9RT3rHR+DW8miDX+3RIlpQRurt6JMQ+Y="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_1",
+    "fletcher_0_5_7",
+    "showybox_2_0_4",
+    "timeliney_0_2_1",
+    "touying_0_6_1",
+]
+description = "An templete based on touying, "
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
+
 [sdu-touying-simpl."0.3.0"]
 url = "https://packages.typst.org/preview/sdu-touying-simpl-0.3.0.tar.gz"
 hash = "sha256-m3FzWgM6/45k9dapyJMUVAii3f7a93SDfRcjLxNppy0="
@@ -15272,17 +17266,59 @@ description = "Box shadows for Typst"
 license = [
     "MIT",
 ]
-homepage = "https://github.com/T1mVo/shadowed"
-
-[shadowed."0.1.0"]
-url = "https://packages.typst.org/preview/shadowed-0.1.0.tar.gz"
-hash = "sha256-cvZ12sPbSGE9ywtAky7/9FYbPc+6wgHbJ4Jaibsrdzo="
-typstDeps = []
-description = "Box shadows for Typst"
+homepage = "https://github.com/T1mVo/shadowed"
+
+[shadowed."0.1.0"]
+url = "https://packages.typst.org/preview/shadowed-0.1.0.tar.gz"
+hash = "sha256-cvZ12sPbSGE9ywtAky7/9FYbPc+6wgHbJ4Jaibsrdzo="
+typstDeps = []
+description = "Box shadows for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/T1mVo/shadowed"
+
+[shane-hhu-thesis."0.6.0"]
+url = "https://packages.typst.org/preview/shane-hhu-thesis-0.6.0.tar.gz"
+hash = "sha256-bF03xav1x/i46hqfvvmyzuPc05iYb/SFfYvWtN1/0Jc="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+]
+description = "河海大学本科生毕业论文（设计）模板。Unofficial Hohai University Undergraduate Thesis (Design) Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
+
+[shane-hhu-thesis."0.5.0"]
+url = "https://packages.typst.org/preview/shane-hhu-thesis-0.5.0.tar.gz"
+hash = "sha256-x/yw4szmAxSPZMMBhzNuOpqpVzL3/oakcQGFqJb7Whk="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+]
+description = "河海大学本科生毕业论文（设计）模板。Unofficial Hohai University Undergraduate Thesis (Design) Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
+
+[shane-hhu-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/shane-hhu-thesis-0.4.0.tar.gz"
+hash = "sha256-l7Odmyl01e1EDjHuVFyOR3brTQELfBxpgLR2bodQMU0="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+]
+description = "河海大学本科生毕业论文（设计）模板。Unofficial Hohai University Undergraduate Thesis (Design) Template"
 license = [
     "MIT",
 ]
-homepage = "https://github.com/T1mVo/shadowed"
+homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
 [shane-hhu-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/shane-hhu-thesis-0.3.0.tar.gz"
@@ -15538,6 +17574,97 @@ license = [
     "MIT",
 ]
 
+[shuosc-shu-bachelor-thesis."0.3.1"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.3.1.tar.gz"
+hash = "sha256-THXfwL3ex2JfwPvwsOmDq268empnlVvce10+NzAcMT8="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "mitex_0_2_5",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
+[shuosc-shu-bachelor-thesis."0.2.2"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.2.2.tar.gz"
+hash = "sha256-R0jmwgDZGPqftULRBmQdEOS3ChUismqgqTfPJZ+tVxo="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
+[shuosc-shu-bachelor-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.2.1.tar.gz"
+hash = "sha256-4IOjtr/FrN557H+fafXfpYYgXQ5exTvLB1kbw0l1nzI="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
+[shuosc-shu-bachelor-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.2.0.tar.gz"
+hash = "sha256-xic62NCqHl7Rny3M1nM5L4K4tEr611MnUusJ6XJ66gU="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
+[shuosc-shu-bachelor-thesis."0.1.5"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.1.5.tar.gz"
+hash = "sha256-f5ejrMNbnJhKVDCL5ByJP6MCX3shHrItxQXAsSZBPQ8="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
+[shuosc-shu-bachelor-thesis."0.1.4"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.1.4.tar.gz"
+hash = "sha256-Oa6lDL0nay/BqXjerJuPRMv9OCPnmNtF6COiZG5faXg="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
 [shuosc-shu-bachelor-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.1.2.tar.gz"
 hash = "sha256-JxZ8ID9XQX9knDDIBVSrHre3PGXVZGJ1qSdkuM9ID9k="
@@ -15658,6 +17785,16 @@ license = [
 ]
 homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
 
+[silky-report-insa."0.5.1"]
+url = "https://packages.typst.org/preview/silky-report-insa-0.5.1.tar.gz"
+hash = "sha256-SnAuJ1qLZ3UE7CMSYO0Y8V+Dz9cYutJT4JksFFZ79AU="
+typstDeps = []
+description = "A template made for reports and other documents of INSA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SkytAsul/INSA-Typst-Template"
+
 [silky-report-insa."0.5.0"]
 url = "https://packages.typst.org/preview/silky-report-insa-0.5.0.tar.gz"
 hash = "sha256-MCwrH+qsAML2U/KwWsnw7nFGlJbGgIq3nprlOnAGTDo="
@@ -15789,6 +17926,21 @@ license = [
 ]
 homepage = "https://github.com/zhao-leo/BUPT-Report-Typst"
 
+[simple-handout."0.1.0"]
+url = "https://packages.typst.org/preview/simple-handout-0.1.0.tar.gz"
+hash = "sha256-7efYd1NTyv44mupckYcQIIuH1xeAuL2M0/E65YB8YKI="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "tablem_0_2_0",
+    "unify_0_7_1",
+]
+description = "A simple handout template, adapted to Chinese"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/simple-handout-template"
+
 [simple-preavis."0.1.0"]
 url = "https://packages.typst.org/preview/simple-preavis-0.1.0.tar.gz"
 hash = "sha256-x5dtbcF3MGGGkGjAYSLHphn7XcrCnmRsf1g27aAq3vI="
@@ -15809,6 +17961,16 @@ license = [
 ]
 homepage = "https://github.com/steadyfall/simple-technical-resume-template"
 
+[simple-tubs-letter."0.1.2"]
+url = "https://packages.typst.org/preview/simple-tubs-letter-0.1.2.tar.gz"
+hash = "sha256-xUDtps2CcFe4FO+2OaMgzZCGdJQKATHhe8PsZHivsNw="
+typstDeps = []
+description = "A letter template resembling the TUBS coorperate design"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/Cangarw/simple-tubs-letter"
+
 [simple-tubs-letter."0.1.1"]
 url = "https://packages.typst.org/preview/simple-tubs-letter-0.1.1.tar.gz"
 hash = "sha256-rmfej0OOGXNDntzUN3N/WsJ4h6A/TISccg0KI9P/JpI="
@@ -15829,6 +17991,16 @@ license = [
 ]
 homepage = "https://github.com/Cangarw/simple-tubs-letter"
 
+[simple-unimi-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/simple-unimi-thesis-0.1.0.tar.gz"
+hash = "sha256-Wx/unndXVOQVl4JHMejOpdCicB7ZWaCkAfuYDSn0XVc="
+typstDeps = []
+description = "Unofficial thesis template for Università Statale degli Studi di Milano"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/Template-Tesi-UniMi"
+
 [simplebnf."0.1.1"]
 url = "https://packages.typst.org/preview/simplebnf-0.1.1.tar.gz"
 hash = "sha256-dGCrPJW/E4rRKwO8Q+M0g1+zuC5N58Y5nrp1l4Q/9W8="
@@ -15974,6 +18146,18 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[sns-polylux-template."0.2.0"]
+url = "https://packages.typst.org/preview/sns-polylux-template-0.2.0.tar.gz"
+hash = "sha256-Sxob5KGV6dfudpvd4vX0Qs8DA09A3BXoof5HtQpLRo8="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Unofficial template for slides in Polylux with SNS and UniPi colors"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/martino.barbieri/polylux-sns-template"
+
 [sns-polylux-template."0.1.0"]
 url = "https://packages.typst.org/preview/sns-polylux-template-0.1.0.tar.gz"
 hash = "sha256-TZ1xokDMAoajLEj2xgG8z74I+iyi9QAKdul62SUnpUo="
@@ -16032,6 +18216,36 @@ license = [
 ]
 homepage = "https://codeberg.org/pfad.fr/typst-songbook"
 
+[songting-book."0.0.2"]
+url = "https://packages.typst.org/preview/songting-book-0.0.2.tar.gz"
+hash = "sha256-uNl6DIU8lxclkuDbwlEsmggUcS2ca6ZMVRWUJKtX3jg="
+typstDeps = [
+    "hydra_0_6_1",
+    "modern-nju-thesis_0_4_0",
+    "numbly_0_1_0",
+    "outrageous_0_4_0",
+]
+description = "Create Chinese-style books effortlessly using markup with built-in styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zhinenggongziliaoku/songting-book"
+
+[songting-book."0.0.1"]
+url = "https://packages.typst.org/preview/songting-book-0.0.1.tar.gz"
+hash = "sha256-UwxV6cO5lmhCRSxwe5/+DBeriTX+1qINFdggVswO0Bo="
+typstDeps = [
+    "hydra_0_6_1",
+    "modern-nju-thesis_0_4_0",
+    "numbly_0_1_0",
+    "outrageous_0_4_0",
+]
+description = "Create Chinese-style books effortlessly using markup with built-in styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zhinenggongziliaoku/songting-book"
+
 [sourcerer."0.2.1"]
 url = "https://packages.typst.org/preview/sourcerer-0.2.1.tar.gz"
 hash = "sha256-WrNizB+4ZYOoIOlJxiuzaWqaI7htDzuGjJ5ZsmfxiAA="
@@ -16339,6 +18553,19 @@ license = [
 ]
 homepage = "https://github.com/Sett17/typst-statastic"
 
+[statementsp."0.1.1"]
+url = "https://packages.typst.org/preview/statementsp-0.1.1.tar.gz"
+hash = "sha256-2Y1Ot1NMoOh9ILbVZe7PGymTD7w4hJkUp5tJeu2FRAE="
+typstDeps = [
+    "headcount_0_1_0",
+    "showybox_2_0_4",
+]
+description = "Happy statement box and its cross reference system"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Riley719/typst-statementsp"
+
 [statementsp."0.1.0"]
 url = "https://packages.typst.org/preview/statementsp-0.1.0.tar.gz"
 hash = "sha256-m+t+94e5wAUrzZrrirROoJceuShgHDrUzqIK1biUdL4="
@@ -16383,6 +18610,16 @@ license = [
 ]
 homepage = "https://github.com/coco33920/stonewall"
 
+[structogrammer."0.1.2"]
+url = "https://packages.typst.org/preview/structogrammer-0.1.2.tar.gz"
+hash = "sha256-q0/P9yStQHs2dQDT820EfLUHMtu0pdIgFa9xn+dLtnM="
+typstDeps = []
+description = "Draw Nassi-Shneiderman diagrams (or structograms"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/czarlie/structogrammer"
+
 [structogrammer."0.1.1"]
 url = "https://packages.typst.org/preview/structogrammer-0.1.1.tar.gz"
 hash = "sha256-kC2pidzajg6i7cJbLodRb0JwTuA3ZuCjrfNzJ+a7OeI="
@@ -16930,6 +19167,16 @@ license = [
 ]
 homepage = "https://github.com/DannySeidel/typst-dhbw-template"
 
+[svgalpha."0.0.1"]
+url = "https://packages.typst.org/preview/svgalpha-0.0.1.tar.gz"
+hash = "sha256-s7q1MoGZ+rNvXHnqA8iFh3qv7HhIwlM4THW44XGZmO4="
+typstDeps = []
+description = "Add global transparency to a SVG image"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pammacdotnet/SVGAlpha"
+
 [swank-tex."0.1.0"]
 url = "https://packages.typst.org/preview/swank-tex-0.1.0.tar.gz"
 hash = "sha256-3QcMzmvAghyaqtRUL6G7NU+XFKTiXNWQL5NgT4pRY40="
@@ -16963,6 +19210,16 @@ license = [
 ]
 homepage = "https://codeberg.org/innocent_zero/typst-resume"
 
+[symbolx."0.1.0"]
+url = "https://packages.typst.org/preview/symbolx-0.1.0.tar.gz"
+hash = "sha256-ST70rYDyS68qAjY7sI4seLYkXD1OnFa9qJrrLy/+IMc="
+typstDeps = []
+description = "More powerful symbols"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/T0mstone/typst-symbolx"
+
 [syntree."0.2.1"]
 url = "https://packages.typst.org/preview/syntree-0.2.1.tar.gz"
 hash = "sha256-rKNxgn7PtqeDPBnDH3hD9HQrB85JeO9uiM5g0m2LDPs="
@@ -16993,6 +19250,16 @@ license = [
 ]
 homepage = "https://github.com/lynn/typst-syntree"
 
+[t4t."0.4.3"]
+url = "https://packages.typst.org/preview/t4t-0.4.3.tar.gz"
+hash = "sha256-vIbBcXk+kynrOVEmpBhFIpYASiQUVBu5TraVhfuY7ro="
+typstDeps = []
+description = "An utility package for typst package authors"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-tools4typst"
+
 [t4t."0.4.2"]
 url = "https://packages.typst.org/preview/t4t-0.4.2.tar.gz"
 hash = "sha256-0aoAPE1c8Xu3escq6+pMhRi3Nc58jv9B0CV47Bz05sE="
@@ -17454,6 +19721,19 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/text-dirr"
 
+[tfguf."0.0.3"]
+url = "https://packages.typst.org/preview/tfguf-0.0.3.tar.gz"
+hash = "sha256-37IYtyMv3zqpZBB08Ywb+7EUGsKMjQu9rrdmQA+LY5k="
+typstDeps = [
+    "physica_0_9_5",
+    "unify_0_7_1",
+]
+description = "Plantilla para hacer TFGs en el Grado en Física de UNIR"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pammacdotnet/TFGUF"
+
 [tfguf."0.0.2"]
 url = "https://packages.typst.org/preview/tfguf-0.0.2.tar.gz"
 hash = "sha256-RSOTvYAxsRXzBH9vfW/9jIIk8KAMjBsmZNJe4mQQXMA="
@@ -17676,6 +19956,22 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-theorion"
 
+[thesist."1.0.2"]
+url = "https://packages.typst.org/preview/thesist-1.0.2.tar.gz"
+hash = "sha256-VSY1Syhq3D7pBdzE9YDX4+P5UpM5CzG/39ad/PwpCZM="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "glossarium_0_5_6",
+    "lovelace_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A Master's thesis template for Instituto Superior Técnico (IST"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tfachada/thesist"
+
 [thesist."1.0.1"]
 url = "https://packages.typst.org/preview/thesist-1.0.1.tar.gz"
 hash = "sha256-cB3PEMShpapW/J1t3x3zkWEFeTdiZLKgafWeTXms0ks="
@@ -17756,6 +20052,16 @@ license = [
 ]
 homepage = "https://github.com/s15n/typst-thmbox"
 
+[thusliding."0.0.1"]
+url = "https://packages.typst.org/preview/thusliding-0.0.1.tar.gz"
+hash = "sha256-JAJxR1twa0AFLAhVjtwm1GShpT5M05ZhQBQhMZ8dInA="
+typstDeps = []
+description = "A slide template for Tsinghua University, modified from https://github.com/skriptum/Diatypst"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Jzzzi/slide-thu"
+
 [tiaoma."0.3.0"]
 url = "https://packages.typst.org/preview/tiaoma-0.3.0.tar.gz"
 hash = "sha256-xhVlYXBXisOzx2/R+fPNtCwEY/QoQXt071Q3m+qUHms="
@@ -17898,6 +20204,19 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timeliney."0.3.0"]
+url = "https://packages.typst.org/preview/timeliney-0.3.0.tar.gz"
+hash = "sha256-k5psWk1IImnwZlg3s/6JH9hZLPlBesq5TAt8bKVnBmw="
+typstDeps = [
+    "cetz_0_3_2",
+    "mantys_0_1_4",
+]
+description = "Create Gantt charts in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pta2002/typst-timeliney"
+
 [timeliney."0.2.1"]
 url = "https://packages.typst.org/preview/timeliney-0.2.1.tar.gz"
 hash = "sha256-c4aWt4hEhtFN5s9zhh7kg3bBRA+6KBkO8doadd0lOi4="
@@ -17959,6 +20278,16 @@ license = [
 ]
 homepage = "https://github.com/sylvanfranklin/tinyset"
 
+[tiptoe."0.3.1"]
+url = "https://packages.typst.org/preview/tiptoe-0.3.1.tar.gz"
+hash = "sha256-e1er8KpCnBYFzKiu39iLVOhQ2vW3KsIzrBZvtN9WcyQ="
+typstDeps = []
+description = "Arrows and other marks for lines and paths"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/tiptoe"
+
 [tiptoe."0.3.0"]
 url = "https://packages.typst.org/preview/tiptoe-0.3.0.tar.gz"
 hash = "sha256-AzT+mOzV4/TsPh9nVHqV35Mu88ljuknWSB54hZ50rUE="
@@ -18018,6 +20347,46 @@ license = [
     "MIT",
 ]
 
+[tntt."0.3.1"]
+url = "https://packages.typst.org/preview/tntt-0.3.1.tar.gz"
+hash = "sha256-nw8c2BeoQe0/oeVvB9F9kINqOJiLllWUZSpOPa1GKYs="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+]
+description = "Tntt is Not a Tex Thesis Template for Tsinghua university"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
+[tntt."0.3.0"]
+url = "https://packages.typst.org/preview/tntt-0.3.0.tar.gz"
+hash = "sha256-ZncSsHMt0gNd7oW5xoH3XCWZZNcbF+8nsctOrgeTxSY="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+]
+description = "Tntt is Not a Tex Thesis Template for Tsinghua university"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
+[tntt."0.2.0"]
+url = "https://packages.typst.org/preview/tntt-0.2.0.tar.gz"
+hash = "sha256-Wk2iKBZZznCJz74WrO3L3ZJF4hBudM7ErssqRVhc6m4="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "tablex_0_0_9",
+]
+description = "Tntt is Not a Tex Thesis Template for Tsinghua university"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
 [tntt."0.1.0"]
 url = "https://packages.typst.org/preview/tntt-0.1.0.tar.gz"
 hash = "sha256-f4NgrD5/fI4EQmBiYDgxFn1DqZPyvVgSgaTm3jgmmmU="
@@ -18405,11 +20774,24 @@ hash = "sha256-VJK5ljDflaRmq8lXTPaql9U8VPDCcuFHz6VFAldYngU="
 typstDeps = [
     "touying_0_3_3",
 ]
-description = "A powerful package for creating presentation slides in Typst"
+description = "A powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
+[touying-brandred-uobristol."0.2.0"]
+url = "https://packages.typst.org/preview/touying-brandred-uobristol-0.2.0.tar.gz"
+hash = "sha256-bowcsWjmkcUxZpanBztjPObvCu3FrU7FuAXSJbTOYZE="
+typstDeps = [
+    "showybox_2_0_4",
+    "touying_0_5_2",
+]
+description = "Touying Slide Theme for University of Bristol"
 license = [
     "MIT",
 ]
-homepage = "https://github.com/touying-typ/touying"
+homepage = "https://github.com/HPDell/touying-brandred-uobristol"
 
 [touying-brandred-uobristol."0.1.3"]
 url = "https://packages.typst.org/preview/touying-brandred-uobristol-0.1.3.tar.gz"
@@ -18607,6 +20989,19 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_USTC_CS"
 
+[touying-quarto-clean."0.1.1"]
+url = "https://packages.typst.org/preview/touying-quarto-clean-0.1.1.tar.gz"
+hash = "sha256-9zYawo4SimWNIrJCKUe27CHJq3er23/YEJa4iTGesrw="
+typstDeps = [
+    "fontawesome_0_5_0",
+    "touying_0_6_1",
+]
+description = "A Clean Slide Theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
+
 [touying-quarto-clean."0.1.0"]
 url = "https://packages.typst.org/preview/touying-quarto-clean-0.1.0.tar.gz"
 hash = "sha256-zjUkMIShayTKau6ZSutmq37zWJWr0ttgu7RZ+DV/TB0="
@@ -18620,6 +21015,22 @@ license = [
 ]
 homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
 
+[touying-quick."0.2.0"]
+url = "https://packages.typst.org/preview/touying-quick-0.2.0.tar.gz"
+hash = "sha256-KJ4P2LudaxyIs9uCqAbMK6+Cn9OwLr0d1NqXBM+Y7RA="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "physica_0_9_5",
+    "theorion_0_3_3",
+    "touying_0_6_1",
+]
+description = "A quick-start template based on touying for academic reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/touying-quick.git"
+
 [touying-quick."0.1.0"]
 url = "https://packages.typst.org/preview/touying-quick-0.1.0.tar.gz"
 hash = "sha256-BRYPSevmKHiy9rX6VG+yRlvbPuwoc7oy0owQdW3P3gk="
@@ -18701,6 +21112,30 @@ license = [
 ]
 homepage = "https://github.com/exAClior/touying-simpl-hkustgz"
 
+[touying-unistra-pristine."1.4.1"]
+url = "https://packages.typst.org/preview/touying-unistra-pristine-1.4.1.tar.gz"
+hash = "sha256-4X1Wh/8oPbTfMtjmjo3ACJXsltkh2Jnlib5JTGJpMGU="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Touying theme adhering to the core principles of the style guide of the University of Strasbourg, France"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/spidersouris/touying-unistra-pristine"
+
+[touying-unistra-pristine."1.4.0"]
+url = "https://packages.typst.org/preview/touying-unistra-pristine-1.4.0.tar.gz"
+hash = "sha256-WuW+2A3PRyVUNAmrCHealAAhIs0JeJ+9SKm/V5lwih4="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Touying theme adhering to the core principles of the style guide of the University of Strasbourg, France"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/spidersouris/touying-unistra-pristine"
+
 [touying-unistra-pristine."1.3.1"]
 url = "https://packages.typst.org/preview/touying-unistra-pristine-1.3.1.tar.gz"
 hash = "sha256-+OPnCXyVUQ1r6drzjxJVC8yCKGIe2xUxokhJDh2qn50="
@@ -19150,6 +21585,18 @@ license = [
     "MPL-2.0",
 ]
 
+[tuhi-labscript-vuw."0.3.0"]
+url = "https://packages.typst.org/preview/tuhi-labscript-vuw-0.3.0.tar.gz"
+hash = "sha256-ka0RDYYLmQxDOhLG+iEc9Hhb+3jEWQfbT3UF9Jk6SCg="
+typstDeps = [
+    "showybox_2_0_4",
+]
+description = "A labscript template for experimental courses"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/vuw-scps/tuhi-labscript-vuw"
+
 [tuhi-labscript-vuw."0.2.0"]
 url = "https://packages.typst.org/preview/tuhi-labscript-vuw-0.2.0.tar.gz"
 hash = "sha256-H99ttKzsviYUcq/mYclHmb6ZDgHf3NmLMEICdddetbI="
@@ -19287,6 +21734,26 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typewind."0.1.0"]
+url = "https://packages.typst.org/preview/typewind-0.1.0.tar.gz"
+hash = "sha256-5metuBpxNEFLS0vx4SaL2hhNEJGDXWYlSq7OLmhyp34="
+typstDeps = []
+description = "tailwindcss colors"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/C4illin/typewind"
+
+[typhorm."0.1.0"]
+url = "https://packages.typst.org/preview/typhorm-0.1.0.tar.gz"
+hash = "sha256-Q4yCy6Lr8Z0jWQUmR8+TANVSJcDXUjArSe8c0FfXzug="
+typstDeps = []
+description = "A set of utility functions for creating complex forms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typhorm.git"
+
 [typographic-resume."0.1.0"]
 url = "https://packages.typst.org/preview/typographic-resume-0.1.0.tar.gz"
 hash = "sha256-0E3XQBFLGniJMBpbyLUReNhYh99CpCd7VkiX0GAEZVQ="
@@ -19357,6 +21824,16 @@ license = [
 ]
 homepage = "https://github.com/TeddyHuang-00/typpuccino"
 
+[typsite."0.1.0"]
+url = "https://packages.typst.org/preview/typsite-0.1.0.tar.gz"
+hash = "sha256-q0M53Wp7BiJ60lvSSw9+f4qRSx+t7S+ma2cXuv++qiI="
+typstDeps = []
+description = "Typsite std lib"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Glomzzz/typsite"
+
 [typsium."0.2.0"]
 url = "https://packages.typst.org/preview/typsium-0.2.0.tar.gz"
 hash = "sha256-6regfP95XRjL1cRahkIjTR0FM+z0bfaVAJFtOkN4oz8="
@@ -19436,6 +21913,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-iso-7010"
 
+[typslides."1.2.6"]
+url = "https://packages.typst.org/preview/typslides-1.2.6.tar.gz"
+hash = "sha256-LHN2Fp1S+X1hw+GkICTaGRRCeOZfWBuakzkDZBvvFRY="
+typstDeps = []
+description = "Minimalistic Typst slides"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/manjavacas/typslides"
+
 [typslides."1.2.5"]
 url = "https://packages.typst.org/preview/typslides-1.2.5.tar.gz"
 hash = "sha256-Jxl8Ptse2uQQgSRDQBZXnAzAsWtrNqDN2fm6gZXDNzA="
@@ -19687,6 +22174,21 @@ license = [
     "MIT",
 ]
 
+[unilab."0.0.4"]
+url = "https://packages.typst.org/preview/unilab-0.0.4.tar.gz"
+hash = "sha256-tL0mHXC4cpXx9TUW1FphUyOLEJib4QJkVXcNyXF4Slc="
+typstDeps = [
+    "chic-hdr_0_5_0",
+    "linguify_0_4_2",
+    "oxifmt_0_2_1",
+    "unify_0_7_1",
+]
+description = "Lab report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/unilab"
+
 [unilab."0.0.2"]
 url = "https://packages.typst.org/preview/unilab-0.0.2.tar.gz"
 hash = "sha256-4C37iqsVl1FGkjD3t8aUrghf7Z8QkTwZyNwZHZoi+Ig="
@@ -19929,6 +22431,16 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/FHICT-typst-template"
 
+[unofficial-fontys-paper-template."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-fontys-paper-template-0.1.0.tar.gz"
+hash = "sha256-Om8rgOfWADg2tV36qv+PonSZWPBbpCjNw0y7hGobVQU="
+typstDeps = []
+description = "This is a template for creating research papers in Typst, tailored for Fontys Hogeschool"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomVer99/Fontys-paper-template"
+
 [unofficial-hka-thesis."1.0.1"]
 url = "https://packages.typst.org/preview/unofficial-hka-thesis-1.0.1.tar.gz"
 hash = "sha256-XLHqe1WvosoePU30Obp38Y5tQ36kAVgrHRxoyQo72qI="
@@ -19955,6 +22467,21 @@ license = [
 ]
 homepage = "https://github.com/AnsgarLichter/unofficial-hka-thesis"
 
+[unofficial-sdu-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/unofficial-sdu-thesis-1.0.0.tar.gz"
+hash = "sha256-RnBRBBqyjwEmjw+I7s8ld1fxRxRuwcx/biTDFXZzoJM="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "numbly_0_1_0",
+]
+description = "山东大学本科毕业论文（设计）模板"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GrooveWJH/unofficial-sdu-thesis"
+
 [unofficial-sdu-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/unofficial-sdu-thesis-0.2.2.tar.gz"
 hash = "sha256-PZBMLtJmY51CEKARfPcOdasT/4DnRjsBoFeabFWlopM="
@@ -20017,6 +22544,40 @@ license = [
 ]
 homepage = "https://github.com/GrooveWJH/unofficial-sdu-thesis"
 
+[unofficial-tyut-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-tyut-thesis-0.1.1.tar.gz"
+hash = "sha256-6qzNBtseYo7TyFYLMcO+6yAriVhjwWlJNj/APnRUIf8="
+typstDeps = [
+    "algo_0_3_6",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+    "pointless-size_0_1_1",
+    "zebraw_0_5_5",
+]
+description = "非官方太原理工大学本科毕业论文 typst 模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pdcxs/unofficial-tyut-thesis"
+
+[unofficial-tyut-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-tyut-thesis-0.1.0.tar.gz"
+hash = "sha256-Lu278XjtqGyRIMouuOMMgGAkmy1TQrw1OtxUGqrEgZo="
+typstDeps = [
+    "algo_0_3_6",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+    "pointless-size_0_1_1",
+    "zebraw_0_5_5",
+]
+description = "非官方太原理工大学本科毕业论文 typst 模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pdcxs/unofficial-tyut-thesis"
+
 [untypsignia."0.1.1"]
 url = "https://packages.typst.org/preview/untypsignia-0.1.1.tar.gz"
 hash = "sha256-skdLt8VjBpWG4eWHArBgPnAxOPcknFrYHCNw7aeiBOE="
@@ -20055,6 +22616,20 @@ license = [
 ]
 homepage = "https://gitlab.com/datsudo/uo-pup-thesis-manuscript"
 
+[uo-tsinghua-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/uo-tsinghua-thesis-0.4.0.tar.gz"
+hash = "sha256-PFNfhGoBUd3aHOAersoaHWAfWeo/3t9ljVjprUYgb3g="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "tablem_0_2_0",
+]
+description = "An unofficial Typst template for Tsinghua University (THU) graduate thesis. 清华大学研究生毕业论文非官方Typst模板。"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/dl-li/uo-Tsinghua-Thesis-Typst-Template"
+
 [uo-tsinghua-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/uo-tsinghua-thesis-0.3.0.tar.gz"
 hash = "sha256-c61R3BlMDC0pzk+FpkOakPYPPr+IGjllz7plbmBK/nE="
@@ -20083,6 +22658,19 @@ license = [
 ]
 homepage = "https://github.com/dl-li/uo-Tsinghua-Thesis-Typst-Template"
 
+[upb-cn-templates."0.2.0"]
+url = "https://packages.typst.org/preview/upb-cn-templates-0.2.0.tar.gz"
+hash = "sha256-SNfqevhWBdoIOSDNarGPQa/L1NmVyYFIk1Ydk7Mj0+Q="
+typstDeps = [
+    "ccicons_1_0_1",
+    "timeliney_0_2_0",
+]
+description = "Templates for seminar reports, thesis proposals, and theses at the Computer Networks Group of Paderborn University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/upb-cn/student-templates-typst"
+
 [upb-cn-templates."0.1.0"]
 url = "https://packages.typst.org/preview/upb-cn-templates-0.1.0.tar.gz"
 hash = "sha256-aY7EfOJN2CHoEURr65IuJwkReXF+bHJnfD9ei9bdLJE="
@@ -20095,6 +22683,18 @@ license = [
 ]
 homepage = "https://github.com/upb-cn/student-templates-typst"
 
+[upb-corporate-design-slides."0.1.3"]
+url = "https://packages.typst.org/preview/upb-corporate-design-slides-0.1.3.tar.gz"
+hash = "sha256-CytayPqjn/iqFVEa2RVBDY1grSrHAlfLGn4qlEQWJMs="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Presentation template for Paderborn University (UPB"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/Kuchenmampfer/upb-corporate-design-slides"
+
 [upb-corporate-design-slides."0.1.2"]
 url = "https://packages.typst.org/preview/upb-corporate-design-slides-0.1.2.tar.gz"
 hash = "sha256-X93El+L4GAiDM9BwiVU8l48MpIAXsWPC4A7z3DTY2ng="
@@ -20141,6 +22741,26 @@ license = [
 ]
 homepage = "https://github.com/bpkleer/typst-academicons"
 
+[use-tabler-icons."0.13.0"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.13.0.tar.gz"
+hash = "sha256-gVqEG2sGy2vJb8Vc45PTN2W6vfT/rVRvekrXtWxG+98="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
+[use-tabler-icons."0.12.0"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.12.0.tar.gz"
+hash = "sha256-Iz2Es9BSLXY4BVCKbPZ87dKnTSnIbg5R6iu6l0eZ2a0="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
 [use-tabler-icons."0.11.0"]
 url = "https://packages.typst.org/preview/use-tabler-icons-0.11.0.tar.gz"
 hash = "sha256-z7Z3MKNpWD2q2aRnu/+gnCbumbFt9P4ss0Ma+M6UzUM="
@@ -20287,6 +22907,34 @@ license = [
 ]
 homepage = "https://github.com/ertugruluyar-github/utype-neuies-reports"
 
+[uwnibook-color."0.2.0"]
+url = "https://packages.typst.org/preview/uwnibook-color-0.2.0.tar.gz"
+hash = "sha256-6gp2NjsS7phGA0k3yY8WmH5/VF4Ejh1E5ZlaChs9lTo="
+typstDeps = [
+    "marginalia_0_2_0",
+]
+description = "A book template for my personal usage, with multilingual support"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/uwni/uwnibook-color"
+
+[uwnibook-color."0.1.0"]
+url = "https://packages.typst.org/preview/uwnibook-color-0.1.0.tar.gz"
+hash = "sha256-0bs1wL85VPuh8njtNrU7ADQmduFVE4+t6z5p8Ow3BLg="
+typstDeps = [
+    "cheq_0_2_2",
+    "marginalia_0_1_4",
+    "tidy_0_4_2",
+    "treet_0_1_1",
+    "zebraw_0_5_5",
+]
+description = "A book template for my personal usage, with multilingual support"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/uwni/uwnibook-color"
+
 [valkyrie."0.2.2"]
 url = "https://packages.typst.org/preview/valkyrie-0.2.2.tar.gz"
 hash = "sha256-9FTVR2mbrCMIrsraUrx8m8U1OwMKzIlvK9ule3cQHLk="
@@ -20339,6 +22987,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/valkyrie"
 
+[vanilla."0.1.1"]
+url = "https://packages.typst.org/preview/vanilla-0.1.1.tar.gz"
+hash = "sha256-r2bgKkQCmqSc1PbieLR+nHDo341dtm/vzfWu3l4ahQY="
+typstDeps = []
+description = "A vanilla Typst package. Aims for minimilist styling fimilar to class MS Word defaults"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/juristack/typst-vanilla"
+
 [vantage-cv."1.0.0"]
 url = "https://packages.typst.org/preview/vantage-cv-1.0.0.tar.gz"
 hash = "sha256-ggyQgxkGUuRJKibB5cIz+8cJGME/ELRwPL1AUnxSTbg="
@@ -20479,6 +23137,49 @@ license = [
 ]
 homepage = "https://github.com/jassielof/typst-templates"
 
+[vibrant-color."0.2.1"]
+url = "https://packages.typst.org/preview/vibrant-color-0.2.1.tar.gz"
+hash = "sha256-5UIXU8aEuFfi1tViqDS+kN0bmqUIQATT2TG6AEcN0Xk="
+typstDeps = []
+description = "A modern template designed for reports with a variety of colors available"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SHAfoin/shafoin-typst-template"
+
+[vibrant-color."0.2.0"]
+url = "https://packages.typst.org/preview/vibrant-color-0.2.0.tar.gz"
+hash = "sha256-+VBb6seh/H78NNas4hhgCazJTzuG4wFiCe9DgIUQ/rc="
+typstDeps = []
+description = "A modern template designed for reports with a variety of colors available"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SHAfoin/shafoin-typst-template"
+
+[vibrant-color."0.1.0"]
+url = "https://packages.typst.org/preview/vibrant-color-0.1.0.tar.gz"
+hash = "sha256-ty3Nf9hthJuHeRRHKFifQeuv7GnTBdLyJvtvGZvh9fE="
+typstDeps = []
+description = "A modern template designed for reports with a variety of colors available"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SHAfoin/shafoin-typst-template"
+
+[vienna-tech."1.1.0"]
+url = "https://packages.typst.org/preview/vienna-tech-1.1.0.tar.gz"
+hash = "sha256-NjSkVzSNMNOJVuck7IsnwVYCfa/+ZJFz9KIwwLw6PVQ="
+typstDeps = [
+    "codly_1_3_0",
+    "rubber-article_0_4_1",
+]
+description = "An unofficial template for writing thesis at the TU Wien civil- and environmental engineering faculty"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/npikall/vienna-tech.git"
+
 [vienna-tech."1.0.0"]
 url = "https://packages.typst.org/preview/vienna-tech-1.0.0.tar.gz"
 hash = "sha256-iFg9YMiy68RfG85RAe9olbAGABtCv95ZpunG/e+wjsA="
@@ -20535,6 +23236,16 @@ license = [
 ]
 homepage = "https://github.com/npikall/vienna-tech.git"
 
+[vlna."0.1.1"]
+url = "https://packages.typst.org/preview/vlna-0.1.1.tar.gz"
+hash = "sha256-g26sPFG6Jb92aI657KAW1sbgaCZzKqUMiCqvha1CdcU="
+typstDeps = []
+description = "Typst reproduction of `luavlna` known from LuaLaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ShinoYumi/typst-vlna/"
+
 [vlna."0.1.0"]
 url = "https://packages.typst.org/preview/vlna-0.1.0.tar.gz"
 hash = "sha256-G3FA/puWLUb1qa6n6pCyD4CIlr10pfgsZ/ZtQmnHr6s="
@@ -20792,7 +23503,7 @@ license = [
 
 [wrap-it."0.1.1"]
 url = "https://packages.typst.org/preview/wrap-it-0.1.1.tar.gz"
-hash = "sha256-2g0RO1YFmxBSzMqlsTq0W3PQVIcmalx4SXqaegP3xAw="
+hash = "sha256-P21JZ1BqVSVsV0J+yFu4GQ+Cw6fynM9DQyCYK3oMrXg="
 typstDeps = []
 description = "Wrap text around figures and content"
 license = [
@@ -20899,6 +23610,28 @@ license = [
     "MPL-2.0",
 ]
 
+[yaml-dadaism."0.2.0"]
+url = "https://packages.typst.org/preview/yaml-dadaism-0.2.0.tar.gz"
+hash = "sha256-aBlXaJDzpqYbZoUpyk4/uuagRKwhTXaX52/44ru+DGM="
+typstDeps = [
+    "cineca_0_5_0",
+]
+description = "Calendar with linear monthly layout filled with yaml-defined events"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/baptiste/yaml-dadaism"
+
+[yaml-dadaism."0.1.0"]
+url = "https://packages.typst.org/preview/yaml-dadaism-0.1.0.tar.gz"
+hash = "sha256-FEDL0cFV1yRN0mvHmyo/lsVxCk11Gk7eWIqT+THlLR8="
+typstDeps = []
+description = "Calendar with linear monthly layout filled with yaml-defined events"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/baptiste/yaml-dadaism"
+
 [yats."0.1.0"]
 url = "https://packages.typst.org/preview/yats-0.1.0.tar.gz"
 hash = "sha256-xmyiwiJBqyFk/VUS6Z6Z/XJecb47demxKk68HdWBZao="
@@ -20909,6 +23642,19 @@ license = [
 ]
 homepage = "https://github.com/0warning0error/typst-yats"
 
+[yinsh-record."1.0.0"]
+url = "https://packages.typst.org/preview/yinsh-record-1.0.0.tar.gz"
+hash = "sha256-yQIzG8lsIla11JRKuP5hwnM4KET3hX553UraaUWLuYI="
+typstDeps = [
+    "cetz_0_3_4",
+    "yinsh_1_0_0",
+]
+description = "Draw yinsh records"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wedipe/yinsh-for-typst"
+
 [yuan-resume."0.1.0"]
 url = "https://packages.typst.org/preview/yuan-resume-0.1.0.tar.gz"
 hash = "sha256-FWEsms0v6M7+T+YiwcINVybnJj53FSYeQpfdz+E4NrQ="
@@ -20919,6 +23665,40 @@ license = [
 ]
 homepage = "https://github.com/visika/yuan-resume"
 
+[zap."0.2.0"]
+url = "https://packages.typst.org/preview/zap-0.2.0.tar.gz"
+hash = "sha256-JpQv3gBoSOjYSfIi8eeCDllRCJIC7hFALoJvxUBs1QE="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "A package to draw amazing electronic circuits using CeTZ superpowers"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/l0uisgrange/zap"
+
+[zap."0.1.0"]
+url = "https://packages.typst.org/preview/zap-0.1.0.tar.gz"
+hash = "sha256-QFu6ENyH+DnPXSt9avJnDIkCCNe75eoV+rdx7jqTqg4="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "A package to draw amazing electronic circuits using CeTZ superpowers"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/l0uisgrange/zap"
+
+[zebraw."0.5.5"]
+url = "https://packages.typst.org/preview/zebraw-0.5.5.tar.gz"
+hash = "sha256-9ippw6VBeXhNHD4WnvPX4HlcraLyGrx8u3Cd6T0lGB0="
+typstDeps = []
+description = "A lightweight and fast package for displaying code blocks with line numbers or highlighting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-zebraw"
+
 [zebraw."0.5.4"]
 url = "https://packages.typst.org/preview/zebraw-0.5.4.tar.gz"
 hash = "sha256-mekAjJe/VoNJ9aHbOpogkEi6QKXV9W7ya+vzkiJFado="
@@ -21175,6 +23955,16 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/zero"
 
+[zh-kit."0.1.0"]
+url = "https://packages.typst.org/preview/zh-kit-0.1.0.tar.gz"
+hash = "sha256-bP6KWHpN5vnqNrRzu2QPJyDO7xr3oAzJilBUv9TKWc8="
+typstDeps = []
+description = "基础的 Typst 中文支持，提供字体配置等核心功能。Add basicly support for Chinese Typeset, likes fonts, etc"
+license = [
+    "LGPL-2.1-only",
+]
+homepage = "https://github.com/ctypst/zh-kit"
+
 [zhconv."0.3.1"]
 url = "https://packages.typst.org/preview/zhconv-0.3.1.tar.gz"
 hash = "sha256-0TyTXVJ73tbTh/y2vGG1ORDwORMve0oQUhyBUO297Lg="
