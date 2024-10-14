From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mingtest: 0.1.9 -> 0.2.1
Date: Mon, 14 Oct 2024 03:08:11 +0000
Message-ID: <348412.patch.b0d40191821b@nixpkgs.nixlore.dev>
In-Reply-To: <348412@nixpkgs.nixlore.dev>
References: <348412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348412/commits/b0d40191821b6eaf56729d5f2c1e59805369119f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mingtest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
index 78ea3d7b995c..af847cd2f77b 100644
--- a/pkgs/by-name/mi/mingtest/package.nix
+++ b/pkgs/by-name/mi/mingtest/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   name = "mingtest";
-  version = "0.1.9";
+  version = "0.2.1";
   src = fetchFromGitHub {
     owner = "craflin";
     repo = "mingtest";
     rev = "refs/tags/${version}";
-    hash = "sha256-Iy2KvFCFk+uoztTVxTY7HMdc5GI4gSGqGmbJePJ5CO8=";
+    hash = "sha256-buFr5w+3YJ2gJeQ8YTsFrUMU9hWq/iAJ6cW6ykvETfM=";
   };
 
   postPatch = ''
