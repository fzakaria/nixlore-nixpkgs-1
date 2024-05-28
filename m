From: "sobte" <i@sobte.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 07:08:57 +0000
Message-ID: <315274.patch.7cd4e5a0fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <315274@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274/commits/7cd4e5a0fcaf2fc39a1b55ee93320709a75e016c
X-GitHub-Login: Sobte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windows10-fonts/languages.nix | 164 +++++++++++++++++
 pkgs/by-name/wi/windows10-fonts/package.nix   |  21 +++
 pkgs/by-name/wi/windows11-fonts/languages.nix | 166 ++++++++++++++++++
 pkgs/by-name/wi/windows11-fonts/package.nix   |  65 +++++++
 4 files changed, 416 insertions(+)
 create mode 100644 pkgs/by-name/wi/windows10-fonts/languages.nix
 create mode 100644 pkgs/by-name/wi/windows10-fonts/package.nix
 create mode 100644 pkgs/by-name/wi/windows11-fonts/languages.nix
 create mode 100644 pkgs/by-name/wi/windows11-fonts/package.nix

diff --git a/pkgs/by-name/wi/windows10-fonts/languages.nix b/pkgs/by-name/wi/windows10-fonts/languages.nix
new file mode 100644
index 000000000000..026089493307
--- /dev/null
+++ b/pkgs/by-name/wi/windows10-fonts/languages.nix
@@ -0,0 +1,164 @@
+{
+  default = [
+    "arial.ttf"
+    "arialbd.ttf"
+    "ariali.ttf"
+    "arialbi.ttf" # Arial
+    "ariblk.ttf" # Arial Black
+    "bahnschrift.ttf" # Bahnschrift
+    "calibri.ttf"
+    "calibrib.ttf"
+    "calibrii.ttf"
+    "calibriz.ttf" # Calibri
+    "calibril.ttf"
+    "calibrili.ttf" # Calibri Light
+    "cambria.ttc"
+    "cambriab.ttf"
+    "cambriai.ttf"
+    "cambriaz.ttf" # Cambria
+    "Candara.ttf"
+    "Candarab.ttf"
+    "Candarai.ttf"
+    "Candaraz.ttf" # Candara
+    "Candaral.ttf"
+    "Candarali.ttf" # Candara Light
+    "comic.ttf"
+    "comicbd.ttf"
+    "comici.ttf"
+    "comicz.ttf" # Comic Sans MS
+    "consola.ttf"
+    "consolab.ttf"
+    "consolai.ttf"
+    "consolaz.ttf" # Consolas
+    "constan.ttf"
+    "constanb.ttf"
+    "constani.ttf"
+    "constanz.ttf" # Constantia
+    "corbel.ttf"
+    "corbelb.ttf"
+    "corbeli.ttf"
+    "corbelz.ttf" # Corbel
+    "corbell.ttf"
+    "corbelli.ttf" # Corbel Light
+    "cour.ttf"
+    "courbd.ttf"
+    "couri.ttf"
+    "courbi.ttf" # Courier New
+    "framd.ttf"
+    "framdit.ttf" # Franklin Gothic Medium
+    "Gabriola.ttf" # Gabriola
+    "georgia.ttf"
+    "georgiab.ttf"
+    "georgiai.ttf"
+    "georgiaz.ttf" # Georgia
+    "impact.ttf" # Impact
+    "Inkfree.ttf" # Ink Free
+    "l_10646.ttf" # Lucida Sans Unicode
+    "lucon.ttf" # Lucida Console
+    "marlett.ttf" # Marlett
+    "micross.ttf" # Microsoft Sans Serifc
+    "pala.ttf"
+    "palab.ttf"
+    "palai.ttf"
+    "palabi.ttf" # Palatino Linotype
+    "segmdl2.ttf" # Segoe MDL2 Assets
+    "segoepr.ttf"
+    "segoeprb.ttf" # Segoe Print
+    "segoesc.ttf"
+    "segoescb.ttf" # Segoe Script
+    "segoeui.ttf"
+    "segoeuib.ttf"
+    "segoeuii.ttf"
+    "segoeuiz.ttf" # Segoe UI
+    "segoeuil.ttf"
+    "seguili.ttf" # Segoe UI Light
+    "segoeuisl.ttf"
+    "seguisli.ttf" # Segoe UI Semilight
+    "seguibl.ttf"
+    "seguibli.ttf" # Segoe UI Black
+    "seguiemj.ttf" # Segoe UI Emoji
+    "seguihis.ttf" # Segoe UI Historic
+    "seguisb.ttf"
+    "seguisbi.ttf" # Segoe UI Semibold
+    "seguisym.ttf" # Segoe UI Symbol
+    "sylfaen.ttf" # Sylfaen
+    "symbol.ttf" # Symbol
+    "tahoma.ttf"
+    "tahomabd.ttf" # Tahoma
+    "times.ttf"
+    "timesbd.ttf"
+    "timesi.ttf"
+    "timesbi.ttf" # Times New Roman
+    "trebuc.ttf"
+    "trebucbd.ttf"
+    "trebucit.ttf"
+    "trebucbi.ttf" # Trebuchet MS
+    "verdana.ttf"
+    "verdanab.ttf"
+    "verdanai.ttf"
+    "verdanaz.ttf" # Verdana
+    "webdings.ttf" # Webdings
+    "wingding.ttf" # Wingdings
+  ];
+
+  japanese = [
+    "msgothic.ttc" # MS Gothic
+    "YuGothR.ttc"
+    "YuGothB.ttc" # Yu Gothic
+    "YuGothM.ttc" # Yu Gothic Medium
+    "YuGothL.ttc" # Yu Gothic Light
+  ];
+
+  korean = [
+    "malgun.ttf"
+    "malgunbd.ttf" # Malgun Gothic
+    "malgunsl.ttf" # Malgun Gothic Semilight
+  ];
+
+  sea = [
+    "javatext.ttf" # Javanese Text
+    "himalaya.ttf" # Microsoft Himalaya
+    "ntailu.ttf"
+    "ntailub.ttf" # Microsoft New Tai Lue
+    "phagspa.ttf"
+    "phagspab.ttf" # Microsoft PhagsPa
+    "taile.ttf"
+    "taileb.ttf" # Microsoft Tai Le
+    "msyi.ttf" # Microsoft Yi Baiti
+    "monbaiti.ttf" # Mongolian Baiti
+    "mmrtext.ttf"
+    "mmrtextb.ttf" # Myanmar Text
+    "Nirmala.ttf"
+    "NirmalaB.ttf" # Nirmala UI
+    "NirmalaS.ttf" # Nirmala UI Semilight
+  ];
+
+  thai = [
+    "LeelawUI.ttf"
+    "LeelaUIb.ttf" # Leelawadee UI
+    "LeelUIsl.ttf" # Leelawadee UI Semilight
+  ];
+
+  zh_cn = [
+    "simsun.ttc" # NSimSun
+    "simsunb.ttf" # SimSun-ExtB
+    "msyh.ttc"
+    "msyhbd.ttc" # Microsoft YaHei
+    "msyhl.ttc" # Microsoft YaHei Light
+  ];
+
+  zh_tw = [
+    "msjh.ttc"
+    "msjhbd.ttc" # Microsoft JhengHei
+    "msjhl.ttc" # Microsoft JhengHei Light
+    "mingliub.ttc" # MingLiU_HKSCS-ExtB
+  ];
+
+  other = [
+    "ebrima.ttf"
+    "ebrimabd.ttf" # Ebrima
+    "gadugi.ttf"
+    "gadugib.ttf" # Gadugi
+    "mvboli.ttf" # MV Boli
+  ];
+}
diff --git a/pkgs/by-name/wi/windows10-fonts/package.nix b/pkgs/by-name/wi/windows10-fonts/package.nix
new file mode 100644
index 000000000000..c4017cdcee88
--- /dev/null
+++ b/pkgs/by-name/wi/windows10-fonts/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchurl,
+  windows11-fonts,
+}:
+(windows11-fonts.override {
+  languages = import ./languages.nix;
+  os = "Microsoft Windows 10";
+}).overrideAttrs
+  (
+    _: prev: {
+      pname = "windows10-fonts";
+      version = "10.0.19045.2006-1";
+      src = fetchurl {
+        url = "https://software-static.download.prss.microsoft.com/dbazure/988969d5-f34g-4e03-ac9d-1f9786c66750/19045.2006.220908-0225.22h2_release_svc_refresh_CLIENTENTERPRISEEVAL_OEMRET_x86FRE_en-us.iso";
+        hash = "sha256-bqeKy1+ojCwJdfZ2zEbKWTtDUYPIFbinxWHlbOkaajk=";
+        # Don't ever cache this
+        meta.license = lib.licenses.unfree;
+      };
+    }
+  )
diff --git a/pkgs/by-name/wi/windows11-fonts/languages.nix b/pkgs/by-name/wi/windows11-fonts/languages.nix
new file mode 100644
index 000000000000..8b7b06898556
--- /dev/null
+++ b/pkgs/by-name/wi/windows11-fonts/languages.nix
@@ -0,0 +1,166 @@
+{
+  default = [
+    "arial.ttf"
+    "arialbd.ttf"
+    "ariali.ttf"
+    "arialbi.ttf" # Arial
+    "ariblk.ttf" # Arial Black
+    "bahnschrift.ttf" # Bahnschrift
+    "calibri.ttf"
+    "calibrib.ttf"
+    "calibrii.ttf"
+    "calibriz.ttf" # Calibri
+    "calibril.ttf"
+    "calibrili.ttf" # Calibri Light
+    "cambria.ttc"
+    "cambriab.ttf"
+    "cambriai.ttf"
+    "cambriaz.ttf" # Cambria
+    "Candara.ttf"
+    "Candarab.ttf"
+    "Candarai.ttf"
+    "Candaraz.ttf" # Candara
+    "Candaral.ttf"
+    "Candarali.ttf" # Candara Light
+    "comic.ttf"
+    "comicbd.ttf"
+    "comici.ttf"
+    "comicz.ttf" # Comic Sans MS
+    "consola.ttf"
+    "consolab.ttf"
+    "consolai.ttf"
+    "consolaz.ttf" # Consolas
+    "constan.ttf"
+    "constanb.ttf"
+    "constani.ttf"
+    "constanz.ttf" # Constantia
+    "corbel.ttf"
+    "corbelb.ttf"
+    "corbeli.ttf"
+    "corbelz.ttf" # Corbel
+    "corbell.ttf"
+    "corbelli.ttf" # Corbel Light
+    "cour.ttf"
+    "courbd.ttf"
+    "couri.ttf"
+    "courbi.ttf" # Courier New
+    "framd.ttf"
+    "framdit.ttf" # Franklin Gothic Medium
+    "Gabriola.ttf" # Gabriola
+    "georgia.ttf"
+    "georgiab.ttf"
+    "georgiai.ttf"
+    "georgiaz.ttf" # Georgia
+    "impact.ttf" # Impact
+    "Inkfree.ttf" # Ink Free
+    "l_10646.ttf" # Lucida Sans Unicode
+    "lucon.ttf" # Lucida Console
+    "marlett.ttf" # Marlett
+    "micross.ttf" # Microsoft Sans Serifc
+    "pala.ttf"
+    "palab.ttf"
+    "palai.ttf"
+    "palabi.ttf" # Palatino Linotype
+    "segmdl2.ttf" # Segoe MDL2 Assets
+    "SegoeIcons.ttf" # Segoe Fluent Icons
+    "segoepr.ttf"
+    "segoeprb.ttf" # Segoe Print
+    "segoesc.ttf"
+    "segoescb.ttf" # Segoe Script
+    "segoeui.ttf"
+    "segoeuib.ttf"
+    "segoeuii.ttf"
+    "segoeuiz.ttf" # Segoe UI
+    "segoeuil.ttf"
+    "seguili.ttf" # Segoe UI Light
+    "segoeuisl.ttf"
+    "seguisli.ttf" # Segoe UI Semilight
+    "seguibl.ttf"
+    "seguibli.ttf" # Segoe UI Black
+    "seguiemj.ttf" # Segoe UI Emoji
+    "seguihis.ttf" # Segoe UI Historic
+    "seguisb.ttf"
+    "seguisbi.ttf" # Segoe UI Semibold
+    "seguisym.ttf" # Segoe UI Symbol
+    "SegUIVar.ttf" # Segoe UI Variable
+    "SitkaVF.ttf"
+    "SitkaVF-Italic.ttf" # Sitka
+    "sylfaen.ttf" # Sylfaen
+    "symbol.ttf" # Symbol
+    "tahoma.ttf"
+    "tahomabd.ttf" # Tahoma
+    "times.ttf"
+    "timesbd.ttf"
+    "timesi.ttf"
+    "timesbi.ttf" # Times New Roman
+    "trebuc.ttf"
+    "trebucbd.ttf"
+    "trebucit.ttf"
+    "trebucbi.ttf" # Trebuchet MS
+    "verdana.ttf"
+    "verdanab.ttf"
+    "verdanai.ttf"
+    "verdanaz.ttf" # Verdana
+    "webdings.ttf" # Webdings
+    "wingding.ttf" # Wingdings
+  ];
+
+  japanese = [
+    "msgothic.ttc" # MS Gothic
+    "YuGothR.ttc"
+    "YuGothB.ttc" # Yu Gothic
+    "YuGothM.ttc" # Yu Gothic Medium
+    "YuGothL.ttc" # Yu Gothic Light
+  ];
+
+  korean = [
+    "malgun.ttf"
+    "malgunbd.ttf" # Malgun Gothic
+    "malgunsl.ttf" # Malgun Gothic Semilight
+  ];
+
+  sea = [
+    "javatext.ttf" # Javanese Text
+    "himalaya.ttf" # Microsoft Himalaya
+    "ntailu.ttf"
+    "ntailub.ttf" # Microsoft New Tai Lue
+    "phagspa.ttf"
+    "phagspab.ttf" # Microsoft PhagsPa
+    "taile.ttf"
+    "taileb.ttf" # Microsoft Tai Le
+    "msyi.ttf" # Microsoft Yi Baiti
+    "monbaiti.ttf" # Mongolian Baiti
+    "mmrtext.ttf"
+    "mmrtextb.ttf" # Myanmar Text
+    "Nirmala.ttc" # Nirmala UI
+  ];
+
+  thai = [
+    "LeelawUI.ttf"
+    "LeelaUIb.ttf" # Leelawadee UI
+    "LeelUIsl.ttf" # Leelawadee UI Semilight
+  ];
+
+  zh_cn = [
+    "simsun.ttc" # NSimSun
+    "simsunb.ttf" # SimSun-ExtB
+    "msyh.ttc"
+    "msyhbd.ttc" # Microsoft YaHei
+    "msyhl.ttc" # Microsoft YaHei Light
+  ];
+
+  zh_tw = [
+    "msjh.ttc"
+    "msjhbd.ttc" # Microsoft JhengHei
+    "msjhl.ttc" # Microsoft JhengHei Light
+    "mingliub.ttc" # MingLiU_HKSCS-ExtB
+  ];
+
+  other = [
+    "ebrima.ttf"
+    "ebrimabd.ttf" # Ebrima
+    "gadugi.ttf"
+    "gadugib.ttf" # Gadugi
+    "mvboli.ttf" # MV Boli
+  ];
+}
diff --git a/pkgs/by-name/wi/windows11-fonts/package.nix b/pkgs/by-name/wi/windows11-fonts/package.nix
new file mode 100644
index 000000000000..af6d4a25fc72
--- /dev/null
+++ b/pkgs/by-name/wi/windows11-fonts/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  p7zip,
+
+  languages ? import ./languages.nix,
+  os ? "Microsoft Windows 11",
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "windows11-fonts";
+  version = "10.0.26100.1742-3";
+
+  src = fetchurl {
+    url = "https://software-static.download.prss.microsoft.com/dbazure/888969d5-f34g-4e03-ac9d-1f9786c66749/26100.1742.240906-0331.ge_release_svc_refresh_CLIENTENTERPRISEEVAL_OEMRET_x64FRE_en-us.iso";
+    hash = "sha256-dVqQ1D6CanS54ZMqNHiLiY4CgnJDm3d+VZPe6NU2Iq4=";
+    # Don't ever cache this
+    meta.license = lib.licenses.unfree;
+  };
+
+  sources = lib.mapAttrs (
+    name: lib.concatMapStringsSep " " (font: "Windows/Fonts/${font}")
+  ) languages;
+  outputs = [ "out" ] ++ builtins.attrNames finalAttrs.sources;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ p7zip ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    7z x $src
+    7z x -aoa sources/install.wim Windows/{Fonts/"*".{ttf,ttc},System32/Licenses/neutral/"*"/"*"/license.rtf}
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+
+    for outputName in ''${!outputs[@]} ; do
+      install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t ''${!outputName}/share/licenses
+
+      if [[ $outputName != "out" ]]; then
+        install -Dm644 ''${sources[$outputName]} -t ''${!outputName}/share/fonts/truetype
+        ln -s ''${!outputName}/share/fonts/truetype/*.{ttf,ttc} $out/share/fonts/truetype
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Some TrueType fonts from ${os} (Arial, Bahnschrift, Calibri, ...)";
+    homepage = "https://learn.microsoft.com/typography/";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ sobte ];
+
+    # Set a non-zero priority to allow easy overriding of the
+    # fontconfig configuration files.
+    priority = 5;
+  };
+})
