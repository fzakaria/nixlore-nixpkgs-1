From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hunspellDictsChromium: add sv_SE
Date: Thu, 05 Jun 2025 22:26:59 +0000
Message-ID: <414357.patch.7f53156148e9@nixpkgs.nixlore.dev>
In-Reply-To: <414357@nixpkgs.nixlore.dev>
References: <414357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414357/commits/7f53156148e9eb5868a1467fb1cd1c8f63108494
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries-chromium.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index 6e2bac906eee..1637f54436e8 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -90,4 +90,13 @@ rec {
     dictFileName = "fr-FR-3-0.bdic";
     shortDescription = "French (France)";
   };
+
+  # SWEDISH
+
+  sv_SE = sv-se;
+  sv-se = mkDictFromChromium {
+    shortName = "sv-se";
+    dictFileName = "sv-SE-3-0.bdic";
+    shortDescription = "Swedish (Sweden)";
+  };
 }
