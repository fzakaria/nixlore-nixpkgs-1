From: "dcdq" <dcdq@diffed.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsm: 0.20.5 -> 0.21.1
Date: Thu, 27 Feb 2025 08:04:46 +0000
Message-ID: <385498.patch.ead27877a5df@nixpkgs.nixlore.dev>
In-Reply-To: <385498@nixpkgs.nixlore.dev>
References: <385498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385498/commits/ead27877a5df342620a9e6fbfc83e84d306dc19d
X-GitHub-Login: dcdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwsm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 93de75b52f6a..e7a8bd48a745 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "uwsm";
-  version = "0.20.5";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "Vladimir-csp";
     repo = "uwsm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RHxA0X3cqHtp4NZl7qlqBYkqOJay8IPoaj12bdouVkc=";
+    hash = "sha256-12x3IUfo+sl/9XQ2rqifit4P76JGozSA0JLnpwtU8vM=";
   };
 
   nativeBuildInputs = [
