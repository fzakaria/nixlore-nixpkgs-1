From: "Ben Lorenz" <bnlrnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-layout-ui: 1.6.14 -> 1.6.15
Date: Wed, 15 Jan 2025 19:51:46 +0000
Message-ID: <374129.patch.e3ff48d93c2a@nixpkgs.nixlore.dev>
In-Reply-To: <374129@nixpkgs.nixlore.dev>
References: <374129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374129/commits/e3ff48d93c2a5783caae14f3d7dfb5c10b35a31f
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlr-layout-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
index 56b122383ac2..5fc6fbe41f8c 100644
--- a/pkgs/by-name/wl/wlr-layout-ui/package.nix
+++ b/pkgs/by-name/wl/wlr-layout-ui/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "wlr-layout-ui";
-  version = "1.6.14";
+  version = "1.6.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdev31";
     repo = "wlr-layout-ui";
     tag = version;
-    hash = "sha256-Qgg4fdxOVkADDOxmQgQFSF/wgrEQihoRNC9oXeQvaoI=";
+    hash = "sha256-9dGwqh4uq7Hc8OjD8mxAnwesoOSCXHjYIWBPylznxu4=";
   };
 
   nativeBuildInputs = [
