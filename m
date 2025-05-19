From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] Update pkgs/by-name/sx/sxwm/package.nix
Date: Mon, 19 May 2025 12:09:50 +0000
Message-ID: <408696.patch.7478517973b2@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/7478517973b297641372cdc096b9f29f46f0fc4b
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/sx/sxwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
index bf0de29c641b..931b09adf52a 100644
--- a/pkgs/by-name/sx/sxwm/package.nix
+++ b/pkgs/by-name/sx/sxwm/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "uint23";
     repo = "sxwm";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-CMqVAHrW5oluTmB/DHg65wf8NCSX5fksH/L+GQXZV+o=";
   };
 
