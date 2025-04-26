From: "Noah" <pro@noahcode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: 3.41.0 -> 3.43.2
Date: Sat, 26 Apr 2025 18:25:44 +0000
Message-ID: <402091.patch.4bf848b6548c@nixpkgs.nixlore.dev>
In-Reply-To: <402091@nixpkgs.nixlore.dev>
References: <402091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402091/commits/4bf848b6548cbc0ca518ed99ed9363646a5a80ba
X-GitHub-Login: noahfraiture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update go-task to last version
---
 pkgs/by-name/go/go-task/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index dc81f175b3dd..48d9eaf0ebff 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "go-task";
-  version = "3.41.0";
+  version = "3.43.2";
 
   src = fetchFromGitHub {
     owner = "go-task";
     repo = "task";
     tag = "v${version}";
-    hash = "sha256-yJ9XTCS0BK+pcQvcbGR2ixwPODJKdfQnHgB1QoTFhzA=";
+    hash = "sha256-duq5OGUFki0OK/U09EmzBtTH5ObXdWwNYrmenUyubr0=";
   };
 
-  vendorHash = "sha256-DR9G+I6PYk8jrR0CZiPqtuULTMekATNSLjyHACOmlbk=";
+  vendorHash = "sha256-3Uu0ozwOgp6vQh+s9nGKojw6xPUI49MjjPqKh9g35lQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
