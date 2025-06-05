From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hunspellDictsChromium: expose mkDictFromChromium
Date: Thu, 05 Jun 2025 22:27:00 +0000
Message-ID: <414357.patch.43f536e5b325@nixpkgs.nixlore.dev>
In-Reply-To: <414357@nixpkgs.nixlore.dev>
References: <414357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414357/commits/43f536e5b3250efb92d85cce96360606adf61f3d
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries-chromium.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index 1637f54436e8..40458378adf3 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -57,6 +57,8 @@ let
 in
 rec {
 
+  inherit mkDictFromChromium;
+
   # ENGLISH
 
   en_US = en-us;
