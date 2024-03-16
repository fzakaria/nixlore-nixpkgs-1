From: "Chloe Arciniega" <solely@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chore: update hash for pnpm devs
Date: Sat, 16 Mar 2024 01:28:10 +0000
Message-ID: <296306.patch.913f01bf7332@nixpkgs.nixlore.dev>
In-Reply-To: <296306@nixpkgs.nixlore.dev>
References: <296306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296306/commits/913f01bf7332e369f2c8ad657a3249b01d1fa02f
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 81340d5798ab..4484b7adf982 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       dontBuild = true;
       dontFixup = true;
       outputHashMode = "recursive";
-      outputHash = "sha256-cnk+KFdvsgG1wGDib7zgIS6/RkrR5EYAHtHcrFSU0Es=";
+      outputHash = "sha256-y7lOkFNcsJlRCiTdTb5AW4a5WXov2+bYyHjuXJHAubQ=";
     };
 
   nativeBuildInputs = [
