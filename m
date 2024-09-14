From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] feat: update gpt-researcher to version 3.1.3
Date: Sat, 14 Sep 2024 22:42:53 +0000
Message-ID: <341928.patch.b4d655960207@nixpkgs.nixlore.dev>
In-Reply-To: <341928@nixpkgs.nixlore.dev>
References: <341928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341928/commits/b4d65596020742fbf2f68bd89c68ef8259db4562
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt-researcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpt-researcher/package.nix b/pkgs/by-name/gp/gpt-researcher/package.nix
index 895356433952..b5220352c8d5 100644
--- a/pkgs/by-name/gp/gpt-researcher/package.nix
+++ b/pkgs/by-name/gp/gpt-researcher/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gpt-researcher";
-  version = "3.0.7";
+  version = "3.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "assafelovic";
     repo = "gpt-researcher";
     rev = "v${version}";
-    hash = "sha256-XCSZrN8pmiNg14umqOAR0zRHvVdQAN/symeYIlDOB4c=";
+    hash = "sha256-gVheOn0c+ua9KY3RWI7tgZ4+oobwR+Mh/HDd014l8Po=";
   };
 
   build-system = [
