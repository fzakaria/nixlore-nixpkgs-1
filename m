From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] fix(zarf): add mainProgram back into the package
Date: Sat, 08 Mar 2025 19:06:14 +0000
Message-ID: <388272.patch.4bd1cad8840d@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/4bd1cad8840de8d412890ef31b4d824dc06eb6c2
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 23873fce95d4..323d0bb8d284 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
+    mainProgram = "zarf";
     homepage = "https://github.com/zarf-dev/zarf";
     license = licenses.asl20;
     maintainers = with maintainers; [
