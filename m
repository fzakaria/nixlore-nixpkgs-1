From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mousam: 1.3.2 -> 1.4.0
Date: Sun, 22 Dec 2024 18:43:28 +0000
Message-ID: <367426.patch.cf8136fdeaad@nixpkgs.nixlore.dev>
In-Reply-To: <367426@nixpkgs.nixlore.dev>
References: <367426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367426/commits/cf8136fdeaadec6cf2f93a59bfb446cf9eaee78e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mousam/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mousam/package.nix b/pkgs/by-name/mo/mousam/package.nix
index 7afaf9615765..72a29c30bd90 100644
--- a/pkgs/by-name/mo/mousam/package.nix
+++ b/pkgs/by-name/mo/mousam/package.nix
@@ -13,15 +13,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mousam";
-  version = "1.3.2";
+  version = "1.4.0";
   # built with meson, not a python format
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "amit9838";
     repo = "mousam";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1gFuMh5Poypmgyk2bpi9v6iK7WkO5KHLs+WsoDpJPeg=";
+    tag = "v${version}";
+    hash = "sha256-wJcexOyQqLQJLCathpt6D0SEJP1AvfLPfhAfNzhknUQ=";
   };
 
   nativeBuildInputs = [
