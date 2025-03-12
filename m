From: "Joao Trindade" <trindade.joao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDictsChromium: add pt_PT and pt_BR
Date: Wed, 12 Mar 2025 23:58:45 +0000
Message-ID: <389395.patch.57c5e9c6b95c@nixpkgs.nixlore.dev>
In-Reply-To: <389395@nixpkgs.nixlore.dev>
References: <389395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389395/commits/57c5e9c6b95c257be13bb1951362f2828f9a9479
X-GitHub-Login: joninvski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries-chromium.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries-chromium.nix b/pkgs/development/libraries/hunspell/dictionaries-chromium.nix
index 6e2bac906eee..07287f5098fa 100644
--- a/pkgs/development/libraries/hunspell/dictionaries-chromium.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries-chromium.nix
@@ -90,4 +90,20 @@ rec {
     dictFileName = "fr-FR-3-0.bdic";
     shortDescription = "French (France)";
   };
+
+  # PORTUGUESE
+
+  pt_PT = pt-pt;
+  pt-pt = mkDictFromChromium {
+    shortName = "pt-pt";
+    dictFileName = "pt-PT-3-0.bdic";
+    shortDescription = "Portuguese (Portugal)";
+  };
+
+  pt_BR = pt-br;
+  pt-br = mkDictFromChromium {
+    shortName = "pt-br";
+    dictFileName = "pt-BR-3-0.bdic";
+    shortDescription = "Portuguese (Brazil)";
+  };
 }
