From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapce-plugins: init
Date: Tue, 20 Aug 2024 15:51:48 +0000
Message-ID: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
In-Reply-To: <336097@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097/commits/e496fb1bb91f68c9f85a9003283ed8cc706487ce
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   7 +
 .../lapce/_maintainers/plugins_update.nu      | 137 ++++++++++++++++++
 .../lapce/plugins/BillyDM/darcula/default.nix |  14 ++
 .../Codextor/material-theme/default.nix       |  14 ++
 .../ConnorSMorrison/spaceduck/default.nix     |  14 ++
 .../plugins/CroxxN/lapce-html/default.nix     |  14 ++
 .../plugins/DissolveDZ/neonight/default.nix   |  14 ++
 .../HTGAzureX1212/rs4lapce/default.nix        |  14 ++
 .../plugins/Hyduez/dou-lapcord/default.nix    |  14 ++
 .../plugins/Hyduez/dou.lapcord/default.nix    |  14 ++
 .../plugins/Incognitux/everblush/default.nix  |  14 ++
 .../plugins/ItzSwirlz/aura-theme/default.nix  |  14 ++
 .../plugins/ItzSwirlz/nord-theme/default.nix  |  14 ++
 .../lapce/plugins/Jalkhov/marge/default.nix   |  14 ++
 .../JarWarren/xcodedark-theme/default.nix     |  14 ++
 .../JarWarren/xcodelight-theme/default.nix    |  14 ++
 .../plugins/KennanHunter/monokai/default.nix  |  14 ++
 .../Lucas3oo/eclipse-theme/default.nix        |  14 ++
 .../MathiasPius/lapce-crates/default.nix      |  14 ++
 .../Mikastiv/ocean-space-refined/default.nix  |  14 ++
 .../lapce/plugins/MinusGix/aleph/default.nix  |  14 ++
 .../plugins/MinusGix/dark-forest/default.nix  |  14 ++
 .../MinusGix/lapce-copilot/default.nix        |  14 ++
 .../plugins/MrFoxPro/lapce-nix/default.nix    |  14 ++
 .../NachiketNamjoshi/gruvbox/default.nix      |  14 ++
 .../Notiee/forest-night-theme/default.nix     |  14 ++
 .../plugins/SimY4/alabaster-theme/default.nix |  14 ++
 .../lapce-angular/default.nix                 |  14 ++
 .../lapce-solargraph/default.nix              |  14 ++
 .../Stepland/monokai-vscode/default.nix       |  14 ++
 .../lapce-github-themes/default.nix           |  14 ++
 .../plugins/VarLad/lapce-julia-ls/default.nix |  14 ++
 .../plugins/WalterOfNone/ayu/default.nix      |  14 ++
 .../abreumatheus/lapce-pyright/default.nix    |  14 ++
 .../abreumatheus/lapce-ruff-lsp/default.nix   |  14 ++
 .../lapce/plugins/ahmrz/aswad/default.nix     |  14 ++
 .../lapce-python-nouse/default.nix            |  14 ++
 .../lapce/plugins/ayhon/adwaita/default.nix   |  14 ++
 .../brocococonut/lapce-svelte/default.nix     |  14 ++
 .../c-sleuth/bright-pastel-icons/default.nix  |  14 ++
 .../pastel-collection-lapce/default.nix       |  14 ++
 .../plugins/d4rkr41n/dracula/default.nix      |  14 ++
 .../dajoha/lapce-php-intelephense/default.nix |  14 ++
 .../editors/lapce/plugins/default.nix         |  90 ++++++++++++
 .../plugins/dyu/nordyu-theme/default.nix      |  14 ++
 .../plugins/dzhou121/lapce-lldb/default.nix   |  14 ++
 .../plugins/dzhou121/lapce-rust/default.nix   |  14 ++
 .../plugins/elo1lson/90s-anime/default.nix    |  14 ++
 .../plugins/elo1lson/lapce-css/default.nix    |  14 ++
 .../plugins/foxlldev/solarized/default.nix    |  14 ++
 .../plugins/ghishadow/catppuccin/default.nix  |  14 ++
 .../plugins/ghishadow/kanagawa/default.nix    |  14 ++
 .../plugins/ghishadow/lapce-swift/default.nix |  14 ++
 .../plugins/ghishadow/lapce-zig/default.nix   |  14 ++
 .../plugins/ghishadow/lightpink/default.nix   |  14 ++
 .../plugins/ghishadow/rose-pine/default.nix   |  14 ++
 .../plugins/ghishadow/tokyo-night/default.nix |  14 ++
 .../hangj/lapce-plugin-all-in-one/default.nix |  14 ++
 .../heartbeast42/neon-night/default.nix       |  14 ++
 .../instance-id/lapce-powershell/default.nix  |  14 ++
 .../plugins/joyme123/thrift-ls/default.nix    |  14 ++
 .../jsanchezba/github-theme/default.nix       |  14 ++
 .../lapce/plugins/lotosbin/guose/default.nix  |  14 ++
 .../nekodival/lapce-racket/default.nix        |  14 ++
 .../plugins/nvarner/typst-lsp/default.nix     |  14 ++
 .../plugins/oknozor/lapce-java/default.nix    |  14 ++
 .../plugins/p-yukusai/black-iris/default.nix  |  14 ++
 .../panekj/lapce-cpp-clangd/default.nix       |  14 ++
 .../plugins/panekj/lapce-deno/default.nix     |  14 ++
 .../lapce/plugins/panekj/lapce-go/default.nix |  14 ++
 .../lapce-material-icon-theme/default.nix     |  14 ++
 .../panekj/lapce-terraform-ls/default.nix     |  14 ++
 .../plugins/panekj/lapce-toml/default.nix     |  14 ++
 .../panekj/lapce-typescript/default.nix       |  14 ++
 .../plugins/panekj/lapce-yaml/default.nix     |  14 ++
 .../plugins/panekj/vscode-themes/default.nix  |  14 ++
 .../plugins/robinv8/lapce-astro/default.nix   |  14 ++
 .../plugins/sharpSteff/csharp/default.nix     |  14 ++
 .../plugins/sleepy-kitten/discord/default.nix |  14 ++
 .../sschober/lapce-plugin-rewrap/default.nix  |  14 ++
 .../plugins/superlou/lapce-python/default.nix |  14 ++
 .../timon-schelling/nushell-lsp/default.nix   |  14 ++
 .../tingfeng-key/lapce-prisma/default.nix     |  14 ++
 .../vikaskaliramna/lapce-deno/default.nix     |  14 ++
 .../plugins/wpkelso/milk-tea/default.nix      |  14 ++
 .../xiaoxin-sky/lapce-rome/default.nix        |  14 ++
 .../plugins/xiaoxin-sky/lapce-vue/default.nix |  14 ++
 .../plugins/zarathir/lapce-dart/default.nix   |  14 ++
 .../zarathir/lapce-markdown/default.nix       |  14 ++
 pkgs/applications/editors/lapce/utils.nix     |  90 ++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 91 files changed, 1532 insertions(+)
 create mode 100755 pkgs/applications/editors/lapce/_maintainers/plugins_update.nu
 create mode 100644 pkgs/applications/editors/lapce/plugins/BillyDM/darcula/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Codextor/material-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ConnorSMorrison/spaceduck/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/CroxxN/lapce-html/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/DissolveDZ/neonight/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/HTGAzureX1212/rs4lapce/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Hyduez/dou-lapcord/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Hyduez/dou.lapcord/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Incognitux/everblush/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ItzSwirlz/aura-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ItzSwirlz/nord-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Jalkhov/marge/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/JarWarren/xcodedark-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/JarWarren/xcodelight-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/KennanHunter/monokai/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Lucas3oo/eclipse-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/MathiasPius/lapce-crates/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Mikastiv/ocean-space-refined/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/MinusGix/aleph/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/MinusGix/dark-forest/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/MinusGix/lapce-copilot/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/MrFoxPro/lapce-nix/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/NachiketNamjoshi/gruvbox/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Notiee/forest-night-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/SimY4/alabaster-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-angular/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-solargraph/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/Stepland/monokai-vscode/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ThePoultryMan/lapce-github-themes/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/VarLad/lapce-julia-ls/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/WalterOfNone/ayu/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-pyright/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-ruff-lsp/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ahmrz/aswad/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/akhildevelops/lapce-python-nouse/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ayhon/adwaita/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/brocococonut/lapce-svelte/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/c-sleuth/bright-pastel-icons/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/c-sleuth/pastel-collection-lapce/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/d4rkr41n/dracula/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/dajoha/lapce-php-intelephense/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/dyu/nordyu-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/dzhou121/lapce-lldb/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/dzhou121/lapce-rust/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/elo1lson/90s-anime/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/elo1lson/lapce-css/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/foxlldev/solarized/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/catppuccin/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/kanagawa/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/lapce-swift/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/lapce-zig/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/lightpink/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/rose-pine/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/ghishadow/tokyo-night/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/hangj/lapce-plugin-all-in-one/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/heartbeast42/neon-night/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/instance-id/lapce-powershell/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/joyme123/thrift-ls/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/jsanchezba/github-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/lotosbin/guose/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/nekodival/lapce-racket/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/nvarner/typst-lsp/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/oknozor/lapce-java/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/p-yukusai/black-iris/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-cpp-clangd/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-deno/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-go/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-material-icon-theme/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-terraform-ls/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-toml/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-typescript/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/lapce-yaml/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/panekj/vscode-themes/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/robinv8/lapce-astro/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/sharpSteff/csharp/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/sleepy-kitten/discord/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/sschober/lapce-plugin-rewrap/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/superlou/lapce-python/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/timon-schelling/nushell-lsp/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/tingfeng-key/lapce-prisma/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/vikaskaliramna/lapce-deno/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/wpkelso/milk-tea/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-rome/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-vue/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/zarathir/lapce-dart/default.nix
 create mode 100644 pkgs/applications/editors/lapce/plugins/zarathir/lapce-markdown/default.nix
 create mode 100644 pkgs/applications/editors/lapce/utils.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index caf93f53b7e8..b1bb94aa6606 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20719,6 +20719,13 @@
     githubId = 3799330;
     name = "Timo Kaufmann";
   };
+  timon-schelling = {
+    name = "Timon Schelling";
+    email = "me@timon.zip";
+    github = "timon-schelling";
+    githubId = 36821505;
+    matrix = "@timon:beeper.com";
+  };
   timor = {
     email = "timor.dd@googlemail.com";
     github = "timor";
diff --git a/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu b/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu
new file mode 100755
index 000000000000..93f0026d57e5
--- /dev/null
+++ b/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu
@@ -0,0 +1,137 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p nushell
+
+cd $env.FILE_PWD
+cd .. # exit _maintainers folder
+
+$env.NIX_CONFIG = "experimental-features = nix-command flakes\n"
+
+let plugins_dir = "plugins"
+let index_path = $"($plugins_dir)/.#index.json"
+
+mkdir $plugins_dir
+
+if not ($index_path | path exists) {
+    mut plugins = []
+    mut offset = 0
+    let limit = 50
+    loop {
+        let url = $"https://plugins.lapce.dev/api/v1/plugins?offset=($offset)&limit=($limit)"
+        let response = http get $url
+        let total = $response | get total
+        $offset = ($response | get offset) + $limit
+        $plugins = ($plugins | append ($response | get plugins))
+        if $offset >= $total {
+            break
+        }
+    }
+    $plugins = ($plugins | select author name version description repository)
+    $plugins
+        | sort-by author name
+        | insert hash null
+        | insert updated false
+        | insert broken false
+        | to json | save $index_path
+}
+
+loop {
+    let plugins_with_no_hash = open $index_path | filter { $in.hash == null and not $in.broken }
+    if $plugins_with_no_hash == [] {
+        break
+    }
+    let plugin = $plugins_with_no_hash | first
+    let author = $plugin.author
+    let name = $plugin.name
+    let version = $plugin.version
+
+    let url = $"https://plugins.lapce.dev/api/v1/plugins/($author)/($name)/($version)/download"
+    let url = http get $url
+    let file = $"lapce-plugin-($author)-($name)-($version).tar.zstd"
+    let hash = nix-prefetch-url --type sha256 --name $file $url | complete | get stdout | str trim
+    let hash = (if $hash != "" {
+        nix run "nixpkgs#nixVersions.nix_2_22" -- hash convert --hash-algo sha256 --from nix32 $hash
+    } else { "" })
+
+    print $"($author) ($name) ($version): ($hash)"
+
+    open $index_path | each {
+        if $in.author == $author and $in.name == $name and $in.version == $version {
+            if $hash != "" {
+                $in | update hash $hash
+            } else {
+                $in | update broken true
+            }
+        } else {
+            $in
+        }
+    } | collect | sort-by author name | to json | save -f $index_path
+}
+
+loop {
+    let plugins_not_updated = open $index_path | filter { not $in.updated and not $in.broken}
+    if $plugins_not_updated == [] {
+        break
+    }
+    let plugin = $plugins_not_updated | first
+    let author = $plugin.author
+    let name = $plugin.name
+    let version = $plugin.version
+    let hash = $plugin.hash
+    let description = ($plugin.description | str replace --all "\"" "\\\"")
+
+    let plugin_dir = $"($plugins_dir)/($author)/($name)"
+    mkdir $plugin_dir
+    [
+        $"{ lapce-utils, lib }:",
+        $"",
+        $"lapce-utils.pluginFromRegistry {",
+        $"  author = \"($author)\";",
+        $"  name = \"($name)\";",
+        $"  version = \"($version)\";",
+        $"  hash = \"($hash)\";",
+        $"  meta = {",
+        $"    description = \"($description)\";",
+        $"    homepage = \"https://plugins.lapce.dev/plugins/($author)/($name)\";",
+        $"    maintainers = with lib.maintainers; [ timon-schelling ];",
+        $"    license = with lib.licenses; [ unfreeRedistributable ];",
+        $"  };",
+        $"}",
+        $"",
+    ] | str join "\n" | save -f $"($plugin_dir)/default.nix"
+
+    open $index_path | each {
+        if $in.author == $author and $in.name == $name and $in.version == $version {
+            $in | update updated true
+        } else {
+            $in
+        }
+    } | collect | sort-by author name | to json | save -f $index_path
+}
+
+let plugins_not_brocken = open $index_path | filter { not $in.broken }
+if $plugins_not_brocken == [] {
+    exit 0
+}
+
+let call_packages = $plugins_not_brocken | each {
+    mut author = $in.author
+    mut name = $in.name
+    if ($author | find --regex "^[0-9].*") != null {
+        $author = $"\"($author)\""
+    }
+    if ($name | find --regex "^[0-9].*") != null {
+        $name = $"\"($name)\""
+    }
+    $"  ($author).($name) = callPackage ./($in.author)/($in.name) { };"
+}
+
+[
+    $"{ callPackage }:",
+    $"",
+    $"{",
+]
+| append $call_packages
+| append [
+    $"}",
+    $"",
+] | str join "\n" | save -f $"($plugins_dir)/default.nix"
diff --git a/pkgs/applications/editors/lapce/plugins/BillyDM/darcula/default.nix b/pkgs/applications/editors/lapce/plugins/BillyDM/darcula/default.nix
new file mode 100644
index 000000000000..2b2a64d2a9d1
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/BillyDM/darcula/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "BillyDM";
+  name = "darcula";
+  version = "0.3.0";
+  hash = "sha256-yJBmYBZYXpSMd25KpmovTay1p/teegwHxgqQ5FgWN0U=";
+  meta = {
+    description = "Darcula color theme";
+    homepage = "https://plugins.lapce.dev/plugins/BillyDM/darcula";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Codextor/material-theme/default.nix b/pkgs/applications/editors/lapce/plugins/Codextor/material-theme/default.nix
new file mode 100644
index 000000000000..f5ff723d5b6d
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Codextor/material-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Codextor";
+  name = "material-theme";
+  version = "1.2.0";
+  hash = "sha256-qHE80Ickzm6qZcuMVb91BIvsRT7sivz34uByILdf1iY=";
+  meta = {
+    description = "Material Theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/Codextor/material-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ConnorSMorrison/spaceduck/default.nix b/pkgs/applications/editors/lapce/plugins/ConnorSMorrison/spaceduck/default.nix
new file mode 100644
index 000000000000..f00e8b448411
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ConnorSMorrison/spaceduck/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ConnorSMorrison";
+  name = "spaceduck";
+  version = "0.0.1";
+  hash = "sha256-HjtzZSC161c9EH7sCogzphXMuH1VGTt1rODp0UC9Dh4=";
+  meta = {
+    description = "Lapce theme of Spaceduck";
+    homepage = "https://plugins.lapce.dev/plugins/ConnorSMorrison/spaceduck";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/CroxxN/lapce-html/default.nix b/pkgs/applications/editors/lapce/plugins/CroxxN/lapce-html/default.nix
new file mode 100644
index 000000000000..cc6d6548ab68
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/CroxxN/lapce-html/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "CroxxN";
+  name = "lapce-html";
+  version = "0.0.1";
+  hash = "sha256-/uazWNQ7mDWPsCAffChz2xyYiJXmKksGkBNiqXKroHg=";
+  meta = {
+    description = "HTML lsp for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/CroxxN/lapce-html";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/DissolveDZ/neonight/default.nix b/pkgs/applications/editors/lapce/plugins/DissolveDZ/neonight/default.nix
new file mode 100644
index 000000000000..390bdb4d12cc
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/DissolveDZ/neonight/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "DissolveDZ";
+  name = "neonight";
+  version = "0.1.0";
+  hash = "sha256-QKnf0zXbbLG8yTkGNJXoYemY521Fjr/hMTYSVYQywP0=";
+  meta = {
+    description = "A modern dark theme made specifically for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/DissolveDZ/neonight";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/HTGAzureX1212/rs4lapce/default.nix b/pkgs/applications/editors/lapce/plugins/HTGAzureX1212/rs4lapce/default.nix
new file mode 100644
index 000000000000..0df4f4e95430
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/HTGAzureX1212/rs4lapce/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "HTGAzureX1212";
+  name = "rs4lapce";
+  version = "0.2.0";
+  hash = "sha256-DzvI540fYBoiibdhZWlhbbxJJnN2z9NQSVLR06druCA=";
+  meta = {
+    description = "Rust plugin for Lapce, powered by Rust Analyzer";
+    homepage = "https://plugins.lapce.dev/plugins/HTGAzureX1212/rs4lapce";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Hyduez/dou-lapcord/default.nix b/pkgs/applications/editors/lapce/plugins/Hyduez/dou-lapcord/default.nix
new file mode 100644
index 000000000000..cdd73ca77d71
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Hyduez/dou-lapcord/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Hyduez";
+  name = "dou-lapcord";
+  version = "2.1.3";
+  hash = "sha256-Rze956JhxnuArJIUjDplzT/k8ThxK/ESSpGBQqcPiC4=";
+  meta = {
+    description = "Discord Rich Presence extension for Lapce.";
+    homepage = "https://plugins.lapce.dev/plugins/Hyduez/dou-lapcord";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Hyduez/dou.lapcord/default.nix b/pkgs/applications/editors/lapce/plugins/Hyduez/dou.lapcord/default.nix
new file mode 100644
index 000000000000..ad7b1df60465
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Hyduez/dou.lapcord/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Hyduez";
+  name = "dou.lapcord";
+  version = "2.0.1";
+  hash = "sha256-jjtY9mKq5homhFZkw2XND5GGAxkH23HJZ4vaYHpHDvk=";
+  meta = {
+    description = "Discord Rich Presence extension for Lapce Editor.";
+    homepage = "https://plugins.lapce.dev/plugins/Hyduez/dou.lapcord";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Incognitux/everblush/default.nix b/pkgs/applications/editors/lapce/plugins/Incognitux/everblush/default.nix
new file mode 100644
index 000000000000..379659d06e03
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Incognitux/everblush/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Incognitux";
+  name = "everblush";
+  version = "0.1.0";
+  hash = "sha256-b2BCnJT6MAzZhpmcjtHaqLxjU8aw25FfyRy7w/o7NWI=";
+  meta = {
+    description = "A Dark, Vibrant and Beatiful colorscheme";
+    homepage = "https://plugins.lapce.dev/plugins/Incognitux/everblush";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ItzSwirlz/aura-theme/default.nix b/pkgs/applications/editors/lapce/plugins/ItzSwirlz/aura-theme/default.nix
new file mode 100644
index 000000000000..b8112fa6a45c
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ItzSwirlz/aura-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ItzSwirlz";
+  name = "aura-theme";
+  version = "0.1.0";
+  hash = "sha256-n44Ap5s0tmM0Ouf0VUm8IMLOboayLSFnpps9jmUjoFU=";
+  meta = {
+    description = "A beautiful dark theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/ItzSwirlz/aura-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ItzSwirlz/nord-theme/default.nix b/pkgs/applications/editors/lapce/plugins/ItzSwirlz/nord-theme/default.nix
new file mode 100644
index 000000000000..c378f84a4e10
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ItzSwirlz/nord-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ItzSwirlz";
+  name = "nord-theme";
+  version = "0.1.1";
+  hash = "sha256-9iCJQlhfhiPAyxp+duPRYbhKl5hmJP4V+xEgZ9BBBZA=";
+  meta = {
+    description = "An arctic, north-bluish color palette.";
+    homepage = "https://plugins.lapce.dev/plugins/ItzSwirlz/nord-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Jalkhov/marge/default.nix b/pkgs/applications/editors/lapce/plugins/Jalkhov/marge/default.nix
new file mode 100644
index 000000000000..f22991b2042f
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Jalkhov/marge/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Jalkhov";
+  name = "marge";
+  version = "0.1.0";
+  hash = "sha256-5BlX4GeqDUdnPVqBjTIRCKaHw/LY9mefLghFKzoIIxs=";
+  meta = {
+    description = "A soft theme inspired in Mariana from Sublime Text 4";
+    homepage = "https://plugins.lapce.dev/plugins/Jalkhov/marge";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/JarWarren/xcodedark-theme/default.nix b/pkgs/applications/editors/lapce/plugins/JarWarren/xcodedark-theme/default.nix
new file mode 100644
index 000000000000..cf6eda28b816
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/JarWarren/xcodedark-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "JarWarren";
+  name = "xcodedark-theme";
+  version = "0.1.1";
+  hash = "sha256-4U/QhsTzQAJCqabdezbl36ivrd0+l4rxUPH2b0C/AJ0=";
+  meta = {
+    description = "Xcode's \"Default (Dark)\" theme.";
+    homepage = "https://plugins.lapce.dev/plugins/JarWarren/xcodedark-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/JarWarren/xcodelight-theme/default.nix b/pkgs/applications/editors/lapce/plugins/JarWarren/xcodelight-theme/default.nix
new file mode 100644
index 000000000000..07f1104ef455
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/JarWarren/xcodelight-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "JarWarren";
+  name = "xcodelight-theme";
+  version = "0.1.2";
+  hash = "sha256-AiLxEJNLlrKiKcjyiGYSAlmktZUsYiPY1R2HnL56Ruk=";
+  meta = {
+    description = "Xcode's \"Default (Light)\" theme.";
+    homepage = "https://plugins.lapce.dev/plugins/JarWarren/xcodelight-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/KennanHunter/monokai/default.nix b/pkgs/applications/editors/lapce/plugins/KennanHunter/monokai/default.nix
new file mode 100644
index 000000000000..4380d436609f
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/KennanHunter/monokai/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "KennanHunter";
+  name = "monokai";
+  version = "0.1.0";
+  hash = "sha256-2wQ7sFBxWXgFhxWN6xkSRpNag4iJCNtIhbIqm97LIAI=";
+  meta = {
+    description = "The Classic Monokai Theme";
+    homepage = "https://plugins.lapce.dev/plugins/KennanHunter/monokai";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Lucas3oo/eclipse-theme/default.nix b/pkgs/applications/editors/lapce/plugins/Lucas3oo/eclipse-theme/default.nix
new file mode 100644
index 000000000000..30df261ba333
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Lucas3oo/eclipse-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Lucas3oo";
+  name = "eclipse-theme";
+  version = "0.0.3";
+  hash = "sha256-/CIXzGoudKs2fEumzBLlSppCx4edy42p0dQqm7I3ltc=";
+  meta = {
+    description = "Lapce theme similar to Eclipse light. Theme name: 'Eclipse Light'.";
+    homepage = "https://plugins.lapce.dev/plugins/Lucas3oo/eclipse-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/MathiasPius/lapce-crates/default.nix b/pkgs/applications/editors/lapce/plugins/MathiasPius/lapce-crates/default.nix
new file mode 100644
index 000000000000..551b21e024fb
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/MathiasPius/lapce-crates/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "MathiasPius";
+  name = "lapce-crates";
+  version = "0.1.0";
+  hash = "sha256-tyUn0a1FoRlMRYFPfSy7FzP2FFZ52s197kAma2rpgXA=";
+  meta = {
+    description = "Crates.io integration for Cargo.toml";
+    homepage = "https://plugins.lapce.dev/plugins/MathiasPius/lapce-crates";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Mikastiv/ocean-space-refined/default.nix b/pkgs/applications/editors/lapce/plugins/Mikastiv/ocean-space-refined/default.nix
new file mode 100644
index 000000000000..d3c795c5d718
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Mikastiv/ocean-space-refined/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Mikastiv";
+  name = "ocean-space-refined";
+  version = "0.1.2";
+  hash = "sha256-+n9Q+e9qzGOqH4hgyh5m09flCpcujhw/6osKdaAqWu8=";
+  meta = {
+    description = "The Deep Oceanic Blue Theme";
+    homepage = "https://plugins.lapce.dev/plugins/Mikastiv/ocean-space-refined";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/MinusGix/aleph/default.nix b/pkgs/applications/editors/lapce/plugins/MinusGix/aleph/default.nix
new file mode 100644
index 000000000000..5a32a1b6ace2
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/MinusGix/aleph/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "MinusGix";
+  name = "aleph";
+  version = "0.3.2";
+  hash = "sha256-ByXVdX0MVZJFN74uWecFgh/BZL6F90OeWdH75RAC17A=";
+  meta = {
+    description = "Dark and colorful theme";
+    homepage = "https://plugins.lapce.dev/plugins/MinusGix/aleph";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/MinusGix/dark-forest/default.nix b/pkgs/applications/editors/lapce/plugins/MinusGix/dark-forest/default.nix
new file mode 100644
index 000000000000..ceb6341b87c6
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/MinusGix/dark-forest/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "MinusGix";
+  name = "dark-forest";
+  version = "0.1.1";
+  hash = "sha256-hYcz54F8ryq5m9drLAvYDPOhbZpOFL0CkZuQeebU26w=";
+  meta = {
+    description = "A dimly lit forest";
+    homepage = "https://plugins.lapce.dev/plugins/MinusGix/dark-forest";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/MinusGix/lapce-copilot/default.nix b/pkgs/applications/editors/lapce/plugins/MinusGix/lapce-copilot/default.nix
new file mode 100644
index 000000000000..32fe731de76d
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/MinusGix/lapce-copilot/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "MinusGix";
+  name = "lapce-copilot";
+  version = "1.0.1";
+  hash = "sha256-+p0BGte0R9cZPNUIkDpItC3s8YZA50bq53Ydjth6n0U=";
+  meta = {
+    description = "Unofficial Github Copilot plugin";
+    homepage = "https://plugins.lapce.dev/plugins/MinusGix/lapce-copilot";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/MrFoxPro/lapce-nix/default.nix b/pkgs/applications/editors/lapce/plugins/MrFoxPro/lapce-nix/default.nix
new file mode 100644
index 000000000000..91d008451024
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/MrFoxPro/lapce-nix/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "MrFoxPro";
+  name = "lapce-nix";
+  version = "0.0.1";
+  hash = "sha256-n+j8p6sB/Bxdp0iY6Gty9Zkpv9Rg34HjKsT1gUuGDzQ=";
+  meta = {
+    description = "Plugin for oxalica/nil: Nix Language server, an incremental analysis assistent for writing in Nix.";
+    homepage = "https://plugins.lapce.dev/plugins/MrFoxPro/lapce-nix";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/NachiketNamjoshi/gruvbox/default.nix b/pkgs/applications/editors/lapce/plugins/NachiketNamjoshi/gruvbox/default.nix
new file mode 100644
index 000000000000..9d9300adbc50
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/NachiketNamjoshi/gruvbox/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "NachiketNamjoshi";
+  name = "gruvbox";
+  version = "0.2.0";
+  hash = "sha256-k7/MylUTXhQtVKHweTAl1ddkUotStr7rdsmmwYKEZOA=";
+  meta = {
+    description = "The Iconic Gruvbox Theme";
+    homepage = "https://plugins.lapce.dev/plugins/NachiketNamjoshi/gruvbox";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Notiee/forest-night-theme/default.nix b/pkgs/applications/editors/lapce/plugins/Notiee/forest-night-theme/default.nix
new file mode 100644
index 000000000000..456dad080b15
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Notiee/forest-night-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Notiee";
+  name = "forest-night-theme";
+  version = "0.1.1";
+  hash = "sha256-G0/L20thvMn9fXBMp7VW5Ci0SJKDb2YNan2rtA4FBAw=";
+  meta = {
+    description = "A true black theme with tasteful forest green accents.";
+    homepage = "https://plugins.lapce.dev/plugins/Notiee/forest-night-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/SimY4/alabaster-theme/default.nix b/pkgs/applications/editors/lapce/plugins/SimY4/alabaster-theme/default.nix
new file mode 100644
index 000000000000..34002aa7aad6
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/SimY4/alabaster-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "SimY4";
+  name = "alabaster-theme";
+  version = "0.1.0";
+  hash = "sha256-J6OKBYixnNf/BBUlZvk14RZFDUgjA6SQ/GoJ5FJO4bs=";
+  meta = {
+    description = "Tonsky's Alabaster theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/SimY4/alabaster-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-angular/default.nix b/pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-angular/default.nix
new file mode 100644
index 000000000000..665d13fd1703
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-angular/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Stanislav-Lapata";
+  name = "lapce-angular";
+  version = "0.1.0";
+  hash = "sha256-0LgJZr/2FxxK9Ys3QXojhAYU3hnaZOzW0RgZvA3Pago=";
+  meta = {
+    description = "Angular plugin for the Lapce Editor - Powered by angular";
+    homepage = "https://plugins.lapce.dev/plugins/Stanislav-Lapata/lapce-angular";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-solargraph/default.nix b/pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-solargraph/default.nix
new file mode 100644
index 000000000000..56cab7cd873f
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Stanislav-Lapata/lapce-solargraph/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Stanislav-Lapata";
+  name = "lapce-solargraph";
+  version = "0.1.2";
+  hash = "sha256-ogi8ZaMp0CYNUYFd91ykGsn/rEoTXSBgsZJni932p9I=";
+  meta = {
+    description = "Ruby plugin for the Lapce Editor - Powered by solargraph";
+    homepage = "https://plugins.lapce.dev/plugins/Stanislav-Lapata/lapce-solargraph";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/Stepland/monokai-vscode/default.nix b/pkgs/applications/editors/lapce/plugins/Stepland/monokai-vscode/default.nix
new file mode 100644
index 000000000000..74f6cfba24a9
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/Stepland/monokai-vscode/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "Stepland";
+  name = "monokai-vscode";
+  version = "1.0.0";
+  hash = "sha256-NoalGt6R+gwPHTHEg35ppbM4u3aeyq9aaU6Mm2jwc78=";
+  meta = {
+    description = "Port of the Monokai theme from VSCode";
+    homepage = "https://plugins.lapce.dev/plugins/Stepland/monokai-vscode";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ThePoultryMan/lapce-github-themes/default.nix b/pkgs/applications/editors/lapce/plugins/ThePoultryMan/lapce-github-themes/default.nix
new file mode 100644
index 000000000000..67137dbe4db0
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ThePoultryMan/lapce-github-themes/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ThePoultryMan";
+  name = "lapce-github-themes";
+  version = "0.1.0";
+  hash = "sha256-8Bmxr7sKDiAVqqghJitoKtTRJJpWHT4RNRSeP1j9U6s=";
+  meta = {
+    description = "Various themes based off of GitHub's themes.";
+    homepage = "https://plugins.lapce.dev/plugins/ThePoultryMan/lapce-github-themes";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/VarLad/lapce-julia-ls/default.nix b/pkgs/applications/editors/lapce/plugins/VarLad/lapce-julia-ls/default.nix
new file mode 100644
index 000000000000..e46448ee958a
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/VarLad/lapce-julia-ls/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "VarLad";
+  name = "lapce-julia-ls";
+  version = "0.0.5";
+  hash = "sha256-FGjDsNj4Z4q3GIwJysBgkE2ws/XQZYK2L7yMIuTkaUU=";
+  meta = {
+    description = "Julia plugin for the Lapce Editor - Powered by LanguageServer.jl";
+    homepage = "https://plugins.lapce.dev/plugins/VarLad/lapce-julia-ls";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/WalterOfNone/ayu/default.nix b/pkgs/applications/editors/lapce/plugins/WalterOfNone/ayu/default.nix
new file mode 100644
index 000000000000..b28ff99681b8
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/WalterOfNone/ayu/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "WalterOfNone";
+  name = "ayu";
+  version = "0.1.2";
+  hash = "sha256-8m9joh8VTkd4fzNevFmZROsQ5Cl7si84oVQ01nTCjdo=";
+  meta = {
+    description = "The Ayu theme";
+    homepage = "https://plugins.lapce.dev/plugins/WalterOfNone/ayu";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-pyright/default.nix b/pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-pyright/default.nix
new file mode 100644
index 000000000000..bc9fb1b612d0
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-pyright/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "abreumatheus";
+  name = "lapce-pyright";
+  version = "0.1.1";
+  hash = "sha256-C1YOg6WcRcN7+br9eCiUzSQVAj/JloH9+fY9IME1bpg=";
+  meta = {
+    description = "Pyright LSP for the Lapce editor.";
+    homepage = "https://plugins.lapce.dev/plugins/abreumatheus/lapce-pyright";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-ruff-lsp/default.nix b/pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-ruff-lsp/default.nix
new file mode 100644
index 000000000000..9847f90a8067
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/abreumatheus/lapce-ruff-lsp/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "abreumatheus";
+  name = "lapce-ruff-lsp";
+  version = "0.1.1";
+  hash = "sha256-ttYWC+GEQlFZR+Qu2rMLiKFDNsFeILRzDl6XQeiqqt0=";
+  meta = {
+    description = "Ruff LSP support for the Lapce editor.";
+    homepage = "https://plugins.lapce.dev/plugins/abreumatheus/lapce-ruff-lsp";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ahmrz/aswad/default.nix b/pkgs/applications/editors/lapce/plugins/ahmrz/aswad/default.nix
new file mode 100644
index 000000000000..e39d1f7cc043
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ahmrz/aswad/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ahmrz";
+  name = "aswad";
+  version = "0.3.0";
+  hash = "sha256-E3CwLOOKkFBzbgFHq1ANs35vsbL3XkuZRZvDvEtZXDA=";
+  meta = {
+    description = "A dark theme for Lapce Editor";
+    homepage = "https://plugins.lapce.dev/plugins/ahmrz/aswad";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/akhildevelops/lapce-python-nouse/default.nix b/pkgs/applications/editors/lapce/plugins/akhildevelops/lapce-python-nouse/default.nix
new file mode 100644
index 000000000000..24b65bc4555e
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/akhildevelops/lapce-python-nouse/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "akhildevelops";
+  name = "lapce-python-nouse";
+  version = "0.4.0";
+  hash = "sha256-Acm9iMOMFCusvzY/BwIMxIFTwnD/EW3eomVrE7I6qdk=";
+  meta = {
+    description = "Don't use this plugin, use https://plugins.lapce.dev/plugins/superlou/lapce-python";
+    homepage = "https://plugins.lapce.dev/plugins/akhildevelops/lapce-python-nouse";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ayhon/adwaita/default.nix b/pkgs/applications/editors/lapce/plugins/ayhon/adwaita/default.nix
new file mode 100644
index 000000000000..4bf56e900ed0
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ayhon/adwaita/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ayhon";
+  name = "adwaita";
+  version = "0.1.0";
+  hash = "sha256-V6KKc506Iy+AyTbgUhcyoS/oRqWYK14FN+D0VenZuD4=";
+  meta = {
+    description = "Adwaita colors for GNOME";
+    homepage = "https://plugins.lapce.dev/plugins/ayhon/adwaita";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/brocococonut/lapce-svelte/default.nix b/pkgs/applications/editors/lapce/plugins/brocococonut/lapce-svelte/default.nix
new file mode 100644
index 000000000000..c4851c182f2c
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/brocococonut/lapce-svelte/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "brocococonut";
+  name = "lapce-svelte";
+  version = "0.1.0";
+  hash = "sha256-XnvhI3FC3JpItPhF7cmpG6Hej/D1UZlW3xdbnz1cI0I=";
+  meta = {
+    description = "Svelte plugin for lapce";
+    homepage = "https://plugins.lapce.dev/plugins/brocococonut/lapce-svelte";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/c-sleuth/bright-pastel-icons/default.nix b/pkgs/applications/editors/lapce/plugins/c-sleuth/bright-pastel-icons/default.nix
new file mode 100644
index 000000000000..390a4223db3a
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/c-sleuth/bright-pastel-icons/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "c-sleuth";
+  name = "bright-pastel-icons";
+  version = "0.0.0";
+  hash = "sha256-+v3cUgKrghxSjCNLgwuWRn/HSIhUu7ERhE8yIEyvz8A=";
+  meta = {
+    description = "Bright Pastel icon theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/c-sleuth/bright-pastel-icons";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/c-sleuth/pastel-collection-lapce/default.nix b/pkgs/applications/editors/lapce/plugins/c-sleuth/pastel-collection-lapce/default.nix
new file mode 100644
index 000000000000..27cc3ea712d1
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/c-sleuth/pastel-collection-lapce/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "c-sleuth";
+  name = "pastel-collection-lapce";
+  version = "0.1.0";
+  hash = "sha256-wtODtc/oAxBB1wH5uQ4c/8g/Awa8kVDlvfxeRwcYUvs=";
+  meta = {
+    description = "A collection of pastel themes for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/c-sleuth/pastel-collection-lapce";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/d4rkr41n/dracula/default.nix b/pkgs/applications/editors/lapce/plugins/d4rkr41n/dracula/default.nix
new file mode 100644
index 000000000000..e3f876f8fa0e
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/d4rkr41n/dracula/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "d4rkr41n";
+  name = "dracula";
+  version = "0.1.0";
+  hash = "sha256-25Suo8qjZjnZ2txsgLLokidZFZEYo7sjBL2ELYL87/Q=";
+  meta = {
+    description = "A dark theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/d4rkr41n/dracula";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/dajoha/lapce-php-intelephense/default.nix b/pkgs/applications/editors/lapce/plugins/dajoha/lapce-php-intelephense/default.nix
new file mode 100644
index 000000000000..e030a16d75e9
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/dajoha/lapce-php-intelephense/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "dajoha";
+  name = "lapce-php-intelephense";
+  version = "0.1.0";
+  hash = "sha256-j3yaijcIbVx28kjHJQSEsTPlu3lgS0uomu9mfvy0/Qw=";
+  meta = {
+    description = "Php for Lapce using Intelephense";
+    homepage = "https://plugins.lapce.dev/plugins/dajoha/lapce-php-intelephense";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/default.nix b/pkgs/applications/editors/lapce/plugins/default.nix
new file mode 100644
index 000000000000..821d83a1a3a2
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/default.nix
@@ -0,0 +1,90 @@
+{ callPackage }:
+
+{
+  BillyDM.darcula = callPackage ./BillyDM/darcula { };
+  Codextor.material-theme = callPackage ./Codextor/material-theme { };
+  ConnorSMorrison.spaceduck = callPackage ./ConnorSMorrison/spaceduck { };
+  CroxxN.lapce-html = callPackage ./CroxxN/lapce-html { };
+  DissolveDZ.neonight = callPackage ./DissolveDZ/neonight { };
+  HTGAzureX1212.rs4lapce = callPackage ./HTGAzureX1212/rs4lapce { };
+  Hyduez.dou-lapcord = callPackage ./Hyduez/dou-lapcord { };
+  Hyduez.dou.lapcord = callPackage ./Hyduez/dou.lapcord { };
+  Incognitux.everblush = callPackage ./Incognitux/everblush { };
+  ItzSwirlz.aura-theme = callPackage ./ItzSwirlz/aura-theme { };
+  ItzSwirlz.nord-theme = callPackage ./ItzSwirlz/nord-theme { };
+  Jalkhov.marge = callPackage ./Jalkhov/marge { };
+  JarWarren.xcodedark-theme = callPackage ./JarWarren/xcodedark-theme { };
+  JarWarren.xcodelight-theme = callPackage ./JarWarren/xcodelight-theme { };
+  KennanHunter.monokai = callPackage ./KennanHunter/monokai { };
+  Lucas3oo.eclipse-theme = callPackage ./Lucas3oo/eclipse-theme { };
+  MathiasPius.lapce-crates = callPackage ./MathiasPius/lapce-crates { };
+  Mikastiv.ocean-space-refined = callPackage ./Mikastiv/ocean-space-refined { };
+  MinusGix.aleph = callPackage ./MinusGix/aleph { };
+  MinusGix.dark-forest = callPackage ./MinusGix/dark-forest { };
+  MinusGix.lapce-copilot = callPackage ./MinusGix/lapce-copilot { };
+  MrFoxPro.lapce-nix = callPackage ./MrFoxPro/lapce-nix { };
+  NachiketNamjoshi.gruvbox = callPackage ./NachiketNamjoshi/gruvbox { };
+  Notiee.forest-night-theme = callPackage ./Notiee/forest-night-theme { };
+  SimY4.alabaster-theme = callPackage ./SimY4/alabaster-theme { };
+  Stanislav-Lapata.lapce-angular = callPackage ./Stanislav-Lapata/lapce-angular { };
+  Stanislav-Lapata.lapce-solargraph = callPackage ./Stanislav-Lapata/lapce-solargraph { };
+  Stepland.monokai-vscode = callPackage ./Stepland/monokai-vscode { };
+  ThePoultryMan.lapce-github-themes = callPackage ./ThePoultryMan/lapce-github-themes { };
+  VarLad.lapce-julia-ls = callPackage ./VarLad/lapce-julia-ls { };
+  WalterOfNone.ayu = callPackage ./WalterOfNone/ayu { };
+  abreumatheus.lapce-pyright = callPackage ./abreumatheus/lapce-pyright { };
+  abreumatheus.lapce-ruff-lsp = callPackage ./abreumatheus/lapce-ruff-lsp { };
+  ahmrz.aswad = callPackage ./ahmrz/aswad { };
+  akhildevelops.lapce-python-nouse = callPackage ./akhildevelops/lapce-python-nouse { };
+  ayhon.adwaita = callPackage ./ayhon/adwaita { };
+  brocococonut.lapce-svelte = callPackage ./brocococonut/lapce-svelte { };
+  c-sleuth.bright-pastel-icons = callPackage ./c-sleuth/bright-pastel-icons { };
+  c-sleuth.pastel-collection-lapce = callPackage ./c-sleuth/pastel-collection-lapce { };
+  d4rkr41n.dracula = callPackage ./d4rkr41n/dracula { };
+  dajoha.lapce-php-intelephense = callPackage ./dajoha/lapce-php-intelephense { };
+  dyu.nordyu-theme = callPackage ./dyu/nordyu-theme { };
+  dzhou121.lapce-lldb = callPackage ./dzhou121/lapce-lldb { };
+  dzhou121.lapce-rust = callPackage ./dzhou121/lapce-rust { };
+  elo1lson."90s-anime" = callPackage ./elo1lson/90s-anime { };
+  elo1lson.lapce-css = callPackage ./elo1lson/lapce-css { };
+  foxlldev.solarized = callPackage ./foxlldev/solarized { };
+  ghishadow.catppuccin = callPackage ./ghishadow/catppuccin { };
+  ghishadow.kanagawa = callPackage ./ghishadow/kanagawa { };
+  ghishadow.lapce-swift = callPackage ./ghishadow/lapce-swift { };
+  ghishadow.lapce-zig = callPackage ./ghishadow/lapce-zig { };
+  ghishadow.lightpink = callPackage ./ghishadow/lightpink { };
+  ghishadow.rose-pine = callPackage ./ghishadow/rose-pine { };
+  ghishadow.tokyo-night = callPackage ./ghishadow/tokyo-night { };
+  hangj.lapce-plugin-all-in-one = callPackage ./hangj/lapce-plugin-all-in-one { };
+  heartbeast42.neon-night = callPackage ./heartbeast42/neon-night { };
+  instance-id.lapce-powershell = callPackage ./instance-id/lapce-powershell { };
+  joyme123.thrift-ls = callPackage ./joyme123/thrift-ls { };
+  jsanchezba.github-theme = callPackage ./jsanchezba/github-theme { };
+  lotosbin.guose = callPackage ./lotosbin/guose { };
+  nekodival.lapce-racket = callPackage ./nekodival/lapce-racket { };
+  nvarner.typst-lsp = callPackage ./nvarner/typst-lsp { };
+  oknozor.lapce-java = callPackage ./oknozor/lapce-java { };
+  p-yukusai.black-iris = callPackage ./p-yukusai/black-iris { };
+  panekj.lapce-cpp-clangd = callPackage ./panekj/lapce-cpp-clangd { };
+  panekj.lapce-deno = callPackage ./panekj/lapce-deno { };
+  panekj.lapce-go = callPackage ./panekj/lapce-go { };
+  panekj.lapce-material-icon-theme = callPackage ./panekj/lapce-material-icon-theme { };
+  panekj.lapce-terraform-ls = callPackage ./panekj/lapce-terraform-ls { };
+  panekj.lapce-toml = callPackage ./panekj/lapce-toml { };
+  panekj.lapce-typescript = callPackage ./panekj/lapce-typescript { };
+  panekj.lapce-yaml = callPackage ./panekj/lapce-yaml { };
+  panekj.vscode-themes = callPackage ./panekj/vscode-themes { };
+  robinv8.lapce-astro = callPackage ./robinv8/lapce-astro { };
+  sharpSteff.csharp = callPackage ./sharpSteff/csharp { };
+  sleepy-kitten.discord = callPackage ./sleepy-kitten/discord { };
+  sschober.lapce-plugin-rewrap = callPackage ./sschober/lapce-plugin-rewrap { };
+  superlou.lapce-python = callPackage ./superlou/lapce-python { };
+  timon-schelling.nushell-lsp = callPackage ./timon-schelling/nushell-lsp { };
+  tingfeng-key.lapce-prisma = callPackage ./tingfeng-key/lapce-prisma { };
+  vikaskaliramna.lapce-deno = callPackage ./vikaskaliramna/lapce-deno { };
+  wpkelso.milk-tea = callPackage ./wpkelso/milk-tea { };
+  xiaoxin-sky.lapce-rome = callPackage ./xiaoxin-sky/lapce-rome { };
+  xiaoxin-sky.lapce-vue = callPackage ./xiaoxin-sky/lapce-vue { };
+  zarathir.lapce-dart = callPackage ./zarathir/lapce-dart { };
+  zarathir.lapce-markdown = callPackage ./zarathir/lapce-markdown { };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/dyu/nordyu-theme/default.nix b/pkgs/applications/editors/lapce/plugins/dyu/nordyu-theme/default.nix
new file mode 100644
index 000000000000..b3ae6a105e9b
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/dyu/nordyu-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "dyu";
+  name = "nordyu-theme";
+  version = "0.1.0";
+  hash = "sha256-E+bP2ZlUcBZDmOK7vQSGuLMGV1pzl6Zt4jdTuwsI83A=";
+  meta = {
+    description = "Nord-based color scheme.";
+    homepage = "https://plugins.lapce.dev/plugins/dyu/nordyu-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/dzhou121/lapce-lldb/default.nix b/pkgs/applications/editors/lapce/plugins/dzhou121/lapce-lldb/default.nix
new file mode 100644
index 000000000000..c602e8914636
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/dzhou121/lapce-lldb/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "dzhou121";
+  name = "lapce-lldb";
+  version = "0.1.1";
+  hash = "sha256-pO1jjG6oOr1N7X/fmivJ3YnAjB/nSSbccMtuS92/y90=";
+  meta = {
+    description = "A debugger powered by LLDB.";
+    homepage = "https://plugins.lapce.dev/plugins/dzhou121/lapce-lldb";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/dzhou121/lapce-rust/default.nix b/pkgs/applications/editors/lapce/plugins/dzhou121/lapce-rust/default.nix
new file mode 100644
index 000000000000..cf2a607e35c5
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/dzhou121/lapce-rust/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "dzhou121";
+  name = "lapce-rust";
+  version = "0.3.1932";
+  hash = "sha256-LJ5tb37aIlTvbW5qCQBs9rOEV9M48BmzGsZD2J6WPw0=";
+  meta = {
+    description = "Rust for Lapce: powered by Rust Analyzer";
+    homepage = "https://plugins.lapce.dev/plugins/dzhou121/lapce-rust";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/elo1lson/90s-anime/default.nix b/pkgs/applications/editors/lapce/plugins/elo1lson/90s-anime/default.nix
new file mode 100644
index 000000000000..40aadc2ddc66
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/elo1lson/90s-anime/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "elo1lson";
+  name = "90s-anime";
+  version = "0.1.0";
+  hash = "sha256-XDpidaJY3yAQEJ0IjjW9OZFKLWPt5Hn71A7SX3r+110=";
+  meta = {
+    description = "A tasteful but still practical colorful theme for Lapce. Great for purple color lovers <3.";
+    homepage = "https://plugins.lapce.dev/plugins/elo1lson/90s-anime";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/elo1lson/lapce-css/default.nix b/pkgs/applications/editors/lapce/plugins/elo1lson/lapce-css/default.nix
new file mode 100644
index 000000000000..b9b866647a62
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/elo1lson/lapce-css/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "elo1lson";
+  name = "lapce-css";
+  version = "0.0.2";
+  hash = "sha256-zqYxsS4Eyd40sp2jrDfAK2j8tJ0o4YVSjY429UTjbSQ=";
+  meta = {
+    description = "Adds CSS and SCSS support";
+    homepage = "https://plugins.lapce.dev/plugins/elo1lson/lapce-css";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/foxlldev/solarized/default.nix b/pkgs/applications/editors/lapce/plugins/foxlldev/solarized/default.nix
new file mode 100644
index 000000000000..3574255bfe21
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/foxlldev/solarized/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "foxlldev";
+  name = "solarized";
+  version = "0.1.1";
+  hash = "sha256-649WE9BcR80HwKnEYEM3O5EgfAiKb/cZFM3bXjjf854=";
+  meta = {
+    description = "Solarized theme for Lapce editor";
+    homepage = "https://plugins.lapce.dev/plugins/foxlldev/solarized";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/catppuccin/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/catppuccin/default.nix
new file mode 100644
index 000000000000..092a18cde956
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/catppuccin/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "catppuccin";
+  version = "0.1.18";
+  hash = "sha256-0J/35D2Vf/TAwpl/hEq0TThikzJWF0yYQd/XrIj+xDo=";
+  meta = {
+    description = "🐭 Soothing pastel theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/catppuccin";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/kanagawa/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/kanagawa/default.nix
new file mode 100644
index 000000000000..e13a139ff218
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/kanagawa/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "kanagawa";
+  version = "0.0.6";
+  hash = "sha256-LdNSPVF7tG4EbN50yU4yKENO6wPWkg9Y7qv7pcZoKSQ=";
+  meta = {
+    description = "dark colorscheme inspired by the colors of the famous painting by Katsushika Hokusai. (based on Neovim theme)";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/kanagawa";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/lapce-swift/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/lapce-swift/default.nix
new file mode 100644
index 000000000000..d3d4ec3d80cb
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/lapce-swift/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "lapce-swift";
+  version = "0.1.4";
+  hash = "sha256-UjHzSX3dMA13AlA73BKtbGnUKVy3h7zN2Um0cv/3fN0=";
+  meta = {
+    description = "Swift for Lapce: powered by sourcekit-lsp";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/lapce-swift";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/lapce-zig/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/lapce-zig/default.nix
new file mode 100644
index 000000000000..7afd5b5f8f83
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/lapce-zig/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "lapce-zig";
+  version = "0.1.1";
+  hash = "sha256-VIqEOoeti283CbdNP+IreRW19lNey5QVWWUWNhclAhU=";
+  meta = {
+    description = "Zig for Lapce: powered by Zig Language Server";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/lapce-zig";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/lightpink/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/lightpink/default.nix
new file mode 100644
index 000000000000..8d09b9d2a6ba
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/lightpink/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "lightpink";
+  version = "0.2.8";
+  hash = "sha256-oVZ+CRexvBlN1s1sDlAV2qoKFY4ZSmNbPhhqhNWz+M8=";
+  meta = {
+    description = "Cute Light Pink";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/lightpink";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/rose-pine/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/rose-pine/default.nix
new file mode 100644
index 000000000000..0e5603b45fdf
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/rose-pine/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "rose-pine";
+  version = "0.2.6";
+  hash = "sha256-V3F+JD5qXA1isT11yHtWZ6vIQx0h7VJaVGrIXL6CGnM=";
+  meta = {
+    description = "Soho vibes for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/rose-pine";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/ghishadow/tokyo-night/default.nix b/pkgs/applications/editors/lapce/plugins/ghishadow/tokyo-night/default.nix
new file mode 100644
index 000000000000..1e92a6893d4e
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/ghishadow/tokyo-night/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "ghishadow";
+  name = "tokyo-night";
+  version = "0.2.0";
+  hash = "sha256-JTHsKph1tdHMH0jG9+hzJ+iEtXhQWH42H3CD8ih5e+A=";
+  meta = {
+    description = "A clean, dark Lapce theme that celebrates the lights of Downtown Tokyo at night.";
+    homepage = "https://plugins.lapce.dev/plugins/ghishadow/tokyo-night";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/hangj/lapce-plugin-all-in-one/default.nix b/pkgs/applications/editors/lapce/plugins/hangj/lapce-plugin-all-in-one/default.nix
new file mode 100644
index 000000000000..dac2c028ea8a
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/hangj/lapce-plugin-all-in-one/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "hangj";
+  name = "lapce-plugin-all-in-one";
+  version = "0.1.0";
+  hash = "sha256-swiW0j4f6hfnC4dHL+dImfmU0AmY1rjxIIbEaanoc40=";
+  meta = {
+    description = "hangj's personal plugin for lapce";
+    homepage = "https://plugins.lapce.dev/plugins/hangj/lapce-plugin-all-in-one";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/heartbeast42/neon-night/default.nix b/pkgs/applications/editors/lapce/plugins/heartbeast42/neon-night/default.nix
new file mode 100644
index 000000000000..9c77f711eac9
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/heartbeast42/neon-night/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "heartbeast42";
+  name = "neon-night";
+  version = "0.1.0";
+  hash = "sha256-jTccfuX6uzi/1CI6Ml5Wnp9SY7cJSktTD9nGtirfpaU=";
+  meta = {
+    description = "Dark Neon theme inspired by the cyberpunk aesthetic and genera, hints of vapor-wave and notes of the 80's";
+    homepage = "https://plugins.lapce.dev/plugins/heartbeast42/neon-night";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/instance-id/lapce-powershell/default.nix b/pkgs/applications/editors/lapce/plugins/instance-id/lapce-powershell/default.nix
new file mode 100644
index 000000000000..6cd97f29705f
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/instance-id/lapce-powershell/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "instance-id";
+  name = "lapce-powershell";
+  version = "0.0.1";
+  hash = "sha256-gQttyneWYYolPnIrBHggbk2XZU9C4+l6SFqfR+rF5L0=";
+  meta = {
+    description = "PowerShell language support for Lapce provided by PowerShell Editor Services";
+    homepage = "https://plugins.lapce.dev/plugins/instance-id/lapce-powershell";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/joyme123/thrift-ls/default.nix b/pkgs/applications/editors/lapce/plugins/joyme123/thrift-ls/default.nix
new file mode 100644
index 000000000000..14920bbd44c0
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/joyme123/thrift-ls/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "joyme123";
+  name = "thrift-ls";
+  version = "0.0.3";
+  hash = "sha256-XEfe7D/sKH5umJcDZ/JtCqniLAaWXNn0Ygbjp1Wmw24=";
+  meta = {
+    description = "thrift language server";
+    homepage = "https://plugins.lapce.dev/plugins/joyme123/thrift-ls";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/jsanchezba/github-theme/default.nix b/pkgs/applications/editors/lapce/plugins/jsanchezba/github-theme/default.nix
new file mode 100644
index 000000000000..40fc9ff0f4dc
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/jsanchezba/github-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "jsanchezba";
+  name = "github-theme";
+  version = "0.1.1";
+  hash = "sha256-vHJSZ9x/vcIBlEzA/81RtAqdSCN20I/E618RmS476Os=";
+  meta = {
+    description = "GitHub Light Theme";
+    homepage = "https://plugins.lapce.dev/plugins/jsanchezba/github-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/lotosbin/guose/default.nix b/pkgs/applications/editors/lapce/plugins/lotosbin/guose/default.nix
new file mode 100644
index 000000000000..f912dc1f1153
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/lotosbin/guose/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "lotosbin";
+  name = "guose";
+  version = "0.0.2";
+  hash = "sha256-pER+Jk1kc1EFseaHV7umqZFjDZ4A+qXuEXy3opBV558=";
+  meta = {
+    description = "China Color Theme";
+    homepage = "https://plugins.lapce.dev/plugins/lotosbin/guose";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/nekodival/lapce-racket/default.nix b/pkgs/applications/editors/lapce/plugins/nekodival/lapce-racket/default.nix
new file mode 100644
index 000000000000..6f9bad7d5b2b
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/nekodival/lapce-racket/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "nekodival";
+  name = "lapce-racket";
+  version = "0.0.1";
+  hash = "sha256-2CJie32BY6pdbNi1D08u6nBmycOANexMGv4mEHqu9oA=";
+  meta = {
+    description = "Simple racket plugin for lapce";
+    homepage = "https://plugins.lapce.dev/plugins/nekodival/lapce-racket";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/nvarner/typst-lsp/default.nix b/pkgs/applications/editors/lapce/plugins/nvarner/typst-lsp/default.nix
new file mode 100644
index 000000000000..161ffc8aa5f7
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/nvarner/typst-lsp/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "nvarner";
+  name = "typst-lsp";
+  version = "0.13.0";
+  hash = "sha256-ibo6fbq7+WvWVZGp1UB8bf+AeXTn70b5fCIkvTmfivQ=";
+  meta = {
+    description = "A language server for Typst";
+    homepage = "https://plugins.lapce.dev/plugins/nvarner/typst-lsp";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/oknozor/lapce-java/default.nix b/pkgs/applications/editors/lapce/plugins/oknozor/lapce-java/default.nix
new file mode 100644
index 000000000000..a87749bf6573
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/oknozor/lapce-java/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "oknozor";
+  name = "lapce-java";
+  version = "0.3.0";
+  hash = "sha256-KbODyIE5QOxCjRBR3c2efuf6QlfxGPLS6zYnMkkUm5s=";
+  meta = {
+    description = "Lapce LSP plugin for java, powered by Eclipse JDT Language Server";
+    homepage = "https://plugins.lapce.dev/plugins/oknozor/lapce-java";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/p-yukusai/black-iris/default.nix b/pkgs/applications/editors/lapce/plugins/p-yukusai/black-iris/default.nix
new file mode 100644
index 000000000000..aef9d2b51d60
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/p-yukusai/black-iris/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "p-yukusai";
+  name = "black-iris";
+  version = "0.1.11";
+  hash = "sha256-Olgf3dcDHwdr9HavrxyPAWTf8rRthpYIRCdaVV3lrWM=";
+  meta = {
+    description = "A dark theme with pastel colors";
+    homepage = "https://plugins.lapce.dev/plugins/p-yukusai/black-iris";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-cpp-clangd/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-cpp-clangd/default.nix
new file mode 100644
index 000000000000..385c11dee10e
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-cpp-clangd/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-cpp-clangd";
+  version = "2024.2.0";
+  hash = "sha256-RHmJdyw7xj0AuDelcbKlmst05IVTMHSadR68porPGQU=";
+  meta = {
+    description = "C/C++ language support";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-cpp-clangd";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-deno/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-deno/default.nix
new file mode 100644
index 000000000000..dc7157f32a1f
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-deno/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-deno";
+  version = "0.0.1+deno.1.41.0";
+  hash = "sha256-m+aW3TVtaO4E263qPjMRJrjbixr5EHWzLeFRbpGs+pU=";
+  meta = {
+    description = "TypeScript, JavaScript and Markdown language support via Deno LSP";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-deno";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-go/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-go/default.nix
new file mode 100644
index 000000000000..2b2d597553fe
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-go/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-go";
+  version = "2023.1.0";
+  hash = "sha256-HZJW28ve7xLoNOBxKNfFnPWs/Prk+/znvUh8jI6YwMI=";
+  meta = {
+    description = "Go for Lapce using gopls";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-go";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-material-icon-theme/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-material-icon-theme/default.nix
new file mode 100644
index 000000000000..3dce85ee8bad
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-material-icon-theme/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-material-icon-theme";
+  version = "0.0.1-beta1";
+  hash = "sha256-rdnghlwYJy+oE7Fp76LuO+6bIUcYYJzxiJA8kLFKLbE=";
+  meta = {
+    description = "Material icon theme for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-material-icon-theme";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-terraform-ls/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-terraform-ls/default.nix
new file mode 100644
index 000000000000..813310e64b3a
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-terraform-ls/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-terraform-ls";
+  version = "0.0.2+terraform-ls.0.32.7";
+  hash = "sha256-hKjT+as+XuXKmSwKsu2p4UdYhc71KojzhZMX/JNoQjw=";
+  meta = {
+    description = "Terraform support for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-terraform-ls";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-toml/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-toml/default.nix
new file mode 100644
index 000000000000..5b6f6fbe52ea
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-toml/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-toml";
+  version = "0.0.0";
+  hash = "sha256-hSXo5d7DuresKfN8lDlC8SCJ/+NeWZcAH8Xbp3kUwNc=";
+  meta = {
+    description = "TOML for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-toml";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-typescript/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-typescript/default.nix
new file mode 100644
index 000000000000..3a367adea312
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-typescript/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-typescript";
+  version = "2022.11.0";
+  hash = "sha256-DChRrXfWSL1lynP7yhP4J+OMsr5A/tyWCv9FS/Ks0ew=";
+  meta = {
+    description = "Typescript & Javascript language support";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-typescript";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/lapce-yaml/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/lapce-yaml/default.nix
new file mode 100644
index 000000000000..0788f201753f
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/lapce-yaml/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "lapce-yaml";
+  version = "0.0.1";
+  hash = "sha256-UV21phSBkZMKV4guArxedRgIB5nJlgcukbhmHDc/baU=";
+  meta = {
+    description = "YAML for Lapce: powered by yaml-language-server";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/lapce-yaml";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/panekj/vscode-themes/default.nix b/pkgs/applications/editors/lapce/plugins/panekj/vscode-themes/default.nix
new file mode 100644
index 000000000000..3b96de2944c1
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/panekj/vscode-themes/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "panekj";
+  name = "vscode-themes";
+  version = "2022.11.0";
+  hash = "sha256-ZwCc8KtdgSiovy92c3yr1/tWGitiq9PJblT89TBz+ek=";
+  meta = {
+    description = "Default dark/light theme used in VS Code";
+    homepage = "https://plugins.lapce.dev/plugins/panekj/vscode-themes";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/robinv8/lapce-astro/default.nix b/pkgs/applications/editors/lapce/plugins/robinv8/lapce-astro/default.nix
new file mode 100644
index 000000000000..a25bfb55b6f5
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/robinv8/lapce-astro/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "robinv8";
+  name = "lapce-astro";
+  version = "0.0.1";
+  hash = "sha256-as92p0ZnBfdNPjKrzknaQx7Mj0W5IU2EZgER7rL+EiI=";
+  meta = {
+    description = "Astro language support for Lapce";
+    homepage = "https://plugins.lapce.dev/plugins/robinv8/lapce-astro";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/sharpSteff/csharp/default.nix b/pkgs/applications/editors/lapce/plugins/sharpSteff/csharp/default.nix
new file mode 100644
index 000000000000..a13149ad8bdd
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/sharpSteff/csharp/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "sharpSteff";
+  name = "csharp";
+  version = "2.0.0";
+  hash = "sha256-2wa11YRRSQVEXHkVQch1lsIVmoiHh1KMFTi2HeQAv2g=";
+  meta = {
+    description = "C# for lapce using csharp-ls";
+    homepage = "https://plugins.lapce.dev/plugins/sharpSteff/csharp";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/sleepy-kitten/discord/default.nix b/pkgs/applications/editors/lapce/plugins/sleepy-kitten/discord/default.nix
new file mode 100644
index 000000000000..fc8ed7269b22
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/sleepy-kitten/discord/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "sleepy-kitten";
+  name = "discord";
+  version = "0.2.1";
+  hash = "sha256-FepeooMjFgKonCcYtF5cPazWP4lEo4gEnIqUzU5tSxU=";
+  meta = {
+    description = "Discord like theme";
+    homepage = "https://plugins.lapce.dev/plugins/sleepy-kitten/discord";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/sschober/lapce-plugin-rewrap/default.nix b/pkgs/applications/editors/lapce/plugins/sschober/lapce-plugin-rewrap/default.nix
new file mode 100644
index 000000000000..da308ef495cf
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/sschober/lapce-plugin-rewrap/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "sschober";
+  name = "lapce-plugin-rewrap";
+  version = "0.0.1";
+  hash = "sha256-GgQ0479WQeMgcSYP7Os/JqMiX1AvHwNIfjEsxSfZHEc=";
+  meta = {
+    description = "Lapce plugin for rewrapping text at defined column widths.";
+    homepage = "https://plugins.lapce.dev/plugins/sschober/lapce-plugin-rewrap";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/superlou/lapce-python/default.nix b/pkgs/applications/editors/lapce/plugins/superlou/lapce-python/default.nix
new file mode 100644
index 000000000000..5ada98f4fcbf
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/superlou/lapce-python/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "superlou";
+  name = "lapce-python";
+  version = "0.3.4";
+  hash = "sha256-YJyuSr2csIOVqW7pEbp2tmnSFioi+fXA4U/8JZPqWf0=";
+  meta = {
+    description = "Python for Lapce using python-lsp-server";
+    homepage = "https://plugins.lapce.dev/plugins/superlou/lapce-python";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/timon-schelling/nushell-lsp/default.nix b/pkgs/applications/editors/lapce/plugins/timon-schelling/nushell-lsp/default.nix
new file mode 100644
index 000000000000..6102941dcc36
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/timon-schelling/nushell-lsp/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "timon-schelling";
+  name = "nushell-lsp";
+  version = "0.1.0-rc2";
+  hash = "sha256-/s982zGl85kxRoibwSpRiXxXD1Dgq6OUVvMXIUPP//4=";
+  meta = {
+    description = "Nushell language plugin using nushell's integrated lsp";
+    homepage = "https://plugins.lapce.dev/plugins/timon-schelling/nushell-lsp";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/tingfeng-key/lapce-prisma/default.nix b/pkgs/applications/editors/lapce/plugins/tingfeng-key/lapce-prisma/default.nix
new file mode 100644
index 000000000000..a465ff7475a8
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/tingfeng-key/lapce-prisma/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "tingfeng-key";
+  name = "lapce-prisma";
+  version = "0.1.0";
+  hash = "sha256-akbIqaKu9qA/+oPyBwLKY/gpEfG5IXNxr2W0bm2URdU=";
+  meta = {
+    description = "Prisma plugin for lapce";
+    homepage = "https://plugins.lapce.dev/plugins/tingfeng-key/lapce-prisma";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/vikaskaliramna/lapce-deno/default.nix b/pkgs/applications/editors/lapce/plugins/vikaskaliramna/lapce-deno/default.nix
new file mode 100644
index 000000000000..08f11aed09a6
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/vikaskaliramna/lapce-deno/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "vikaskaliramna";
+  name = "lapce-deno";
+  version = "0.0.0";
+  hash = "sha256-+hu/qxytlyhAbSqGuDC/Qz53bqHSXhN0OAse+zGErAE=";
+  meta = {
+    description = "Deno";
+    homepage = "https://plugins.lapce.dev/plugins/vikaskaliramna/lapce-deno";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/wpkelso/milk-tea/default.nix b/pkgs/applications/editors/lapce/plugins/wpkelso/milk-tea/default.nix
new file mode 100644
index 000000000000..daa470515709
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/wpkelso/milk-tea/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "wpkelso";
+  name = "milk-tea";
+  version = "0.0.2";
+  hash = "sha256-PERWKCqyUOLAMKJI3fESCY/1gQ/hbsBoySMOQPX088M=";
+  meta = {
+    description = "Theme based around milk tea in its many forms";
+    homepage = "https://plugins.lapce.dev/plugins/wpkelso/milk-tea";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-rome/default.nix b/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-rome/default.nix
new file mode 100644
index 000000000000..eb3683fe434d
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-rome/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "xiaoxin-sky";
+  name = "lapce-rome";
+  version = "0.0.1";
+  hash = "sha256-fChbExavT24DVvtqQMmXdrlvqTUoaUb5WtQly82PSiY=";
+  meta = {
+    description = "a Faster(⚡)  formatter, linter, bundler, and more for JavaScript, TypeScript, JSON, HTML, Markdown, and CSS.";
+    homepage = "https://plugins.lapce.dev/plugins/xiaoxin-sky/lapce-rome";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-vue/default.nix b/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-vue/default.nix
new file mode 100644
index 000000000000..f4b3a35507cd
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/xiaoxin-sky/lapce-vue/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "xiaoxin-sky";
+  name = "lapce-vue";
+  version = "0.0.2";
+  hash = "sha256-vE+jAYMO2+F/XLJQBfFmlelLHS1VJsfFs1YBvbrHsxw=";
+  meta = {
+    description = "vue auto-complete,ts type-check,diagnosis";
+    homepage = "https://plugins.lapce.dev/plugins/xiaoxin-sky/lapce-vue";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/zarathir/lapce-dart/default.nix b/pkgs/applications/editors/lapce/plugins/zarathir/lapce-dart/default.nix
new file mode 100644
index 000000000000..dce99a76c294
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/zarathir/lapce-dart/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "zarathir";
+  name = "lapce-dart";
+  version = "0.3.0";
+  hash = "sha256-XFWBOURWxso4d8sq9Bruh7i5bT5qrSJXr9Qz9AX8GOs=";
+  meta = {
+    description = "Dart for Lapce: powered by dart language-server";
+    homepage = "https://plugins.lapce.dev/plugins/zarathir/lapce-dart";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/plugins/zarathir/lapce-markdown/default.nix b/pkgs/applications/editors/lapce/plugins/zarathir/lapce-markdown/default.nix
new file mode 100644
index 000000000000..9aff2ce75137
--- /dev/null
+++ b/pkgs/applications/editors/lapce/plugins/zarathir/lapce-markdown/default.nix
@@ -0,0 +1,14 @@
+{ lapce-utils, lib }:
+
+lapce-utils.pluginFromRegistry {
+  author = "zarathir";
+  name = "lapce-markdown";
+  version = "0.3.2";
+  hash = "sha256-+fn9enUr9y663m/3xloFau1yuJ34GDHDVWmOwYrSAbY=";
+  meta = {
+    description = "Markdown powered by Marksman";
+    homepage = "https://plugins.lapce.dev/plugins/zarathir/lapce-markdown";
+    maintainers = with lib.maintainers; [ timon-schelling ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/applications/editors/lapce/utils.nix b/pkgs/applications/editors/lapce/utils.nix
new file mode 100644
index 000000000000..348132bdb472
--- /dev/null
+++ b/pkgs/applications/editors/lapce/utils.nix
@@ -0,0 +1,90 @@
+{
+  stdenvNoCC,
+  curl,
+  cacert,
+  zstd,
+  linkFarm,
+}:
+let
+  fetchPluginTarballFromRegistry =
+    {
+      author,
+      name,
+      version,
+      hash,
+      meta,
+    }:
+    stdenvNoCC.mkDerivation (
+      let
+        url = "https://plugins.lapce.dev/api/v1/plugins/${author}/${name}/${version}/download";
+        file = "lapce-plugin-${author}-${name}-${version}.tar.zstd";
+      in
+      {
+        name = file;
+        nativeBuildInputs = [
+          curl
+          cacert
+        ];
+        dontUnpack = true;
+        dontBuild = true;
+        installPhase = ''
+          runHook preInstall
+
+          url="$(curl ${url})"
+          curl -L "$url" -o "$out"
+
+          runHook postInstall
+        '';
+        outputHashAlgo = "sha256";
+        outputHashMode = "flat";
+        outputHash = hash;
+        inherit meta;
+      }
+    );
+  pluginFromRegistry =
+    {
+      author,
+      name,
+      version,
+      hash,
+      meta,
+    }@args:
+    stdenvNoCC.mkDerivation {
+      pname = "lapce-plugin-${author}-${name}";
+      inherit version;
+      src = fetchPluginTarballFromRegistry args;
+      nativeBuildInputs = [ zstd ];
+      dontUnpack = true;
+      dontBuild = true;
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        tar -C $out -xvf $src
+
+        runHook postInstall
+      '';
+      inherit meta;
+    };
+  pluginsFromRegistry =
+    plugins:
+    linkFarm "lapce-plugins" (
+      builtins.listToAttrs (
+        builtins.map (
+          {
+            author,
+            name,
+            version,
+            ...
+          }@plugin:
+          {
+            name = "${author}-${name}-${version}";
+            value = pluginFromRegistry plugin;
+          }
+        ) plugins
+      )
+    );
+in
+{
+  inherit pluginsFromRegistry pluginFromRegistry fetchPluginTarballFromRegistry;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 881cca407868..bc2a1c016a97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5531,6 +5531,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security CoreServices ApplicationServices Carbon AppKit;
   };
 
+  lapce-utils = callPackage ../applications/editors/lapce/utils.nix { };
+
+  lapce-plugins = callPackage ../applications/editors/lapce/plugins { };
+
   lcdproc = callPackage ../servers/monitoring/lcdproc { };
 
   languagetool = callPackage ../tools/text/languagetool {  };
