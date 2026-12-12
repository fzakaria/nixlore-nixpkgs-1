From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elinks: 0.20.0 -> 0.20.1
Date: Sat, 12 Dec 2026 14:40:11 +0000
Message-ID: <601380.patch.7c9b42333a18@nixpkgs.nixlore.dev>
In-Reply-To: <601380@nixpkgs.nixlore.dev>
References: <601380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601380/commits/7c9b42333a18b9b214e53d8ec19a13d808ec777f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elinks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elinks/package.nix b/pkgs/by-name/el/elinks/package.nix
index 5f24438ac799..86d4383c8e8c 100644
--- a/pkgs/by-name/el/elinks/package.nix
+++ b/pkgs/by-name/el/elinks/package.nix
@@ -43,13 +43,13 @@ assert enablePython -> python != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elinks";
-  version = "0.20.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "rkd77";
     repo = "elinks";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oh9nArQ8dkYL4fLSjnnCHbSnxNxJnQmAWD/6Nu7OiiQ=";
+    hash = "sha256-YTJJ4kPF880/bwpjgkXtSdxXXEQjQWWVzdANyhR7SZA=";
   };
 
   outputs = [
