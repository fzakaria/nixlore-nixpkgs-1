From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] backblaze-b2: add missing dependency setuptools
Date: Fri, 22 Dec 2023 05:52:26 +0000
Message-ID: <275980.patch.ed528caa132b@nixpkgs.nixlore.dev>
In-Reply-To: <275980@nixpkgs.nixlore.dev>
References: <275980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275980/commits/ed528caa132bea8ee4fa72a84a3d8b7b4ef95d92
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/backblaze-b2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index a29afaaea40d..ef6c30db5ffc 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -36,6 +36,7 @@ python3Packages.buildPythonApplication rec {
     tqdm
     platformdirs
     packaging
+    setuptools
   ];
 
   nativeCheckInputs = with python3Packages; [
