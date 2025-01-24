From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cloudpan189-go: correct versionCheckHook use
Date: Fri, 24 Jan 2025 01:18:28 +0000
Message-ID: <376275.patch.efdd819a0118@nixpkgs.nixlore.dev>
In-Reply-To: <376275@nixpkgs.nixlore.dev>
References: <376275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376275/commits/efdd819a011889f0fb98093be631468617467a4b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudpan189-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloudpan189-go/package.nix b/pkgs/by-name/cl/cloudpan189-go/package.nix
index e3f61182d052..f3259db43663 100644
--- a/pkgs/by-name/cl/cloudpan189-go/package.nix
+++ b/pkgs/by-name/cl/cloudpan189-go/package.nix
@@ -22,6 +22,7 @@ buildGo122Module rec {
     '';
   };
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
