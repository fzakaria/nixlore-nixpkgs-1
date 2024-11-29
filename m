From: "Casper V. Kristensen" <casper@vkristensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: 2.9.2 -> 2.10.1
Date: Fri, 29 Nov 2024 19:52:41 +0000
Message-ID: <360210.patch.230b623a4700@nixpkgs.nixlore.dev>
In-Reply-To: <360210@nixpkgs.nixlore.dev>
References: <360210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360210/commits/230b623a470032d4b905add7ad801d1a51b889a9
X-GitHub-Login: caspervk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index aa29bd8d11f7..fa1ac4d3c388 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "snowflake";
-  version = "2.9.2";
+  version = "2.10.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -10,10 +10,10 @@ buildGoModule rec {
     owner = "anti-censorship/pluggable-transports";
     repo = "snowflake";
     rev = "v${version}";
-    sha256 = "sha256-QyTyFz4NIuUV7g5f6qV/ujfHYZDnnZmjeBinvcWlo0U=";
+    sha256 = "sha256-cpvLBC4mGz4iSP+d3qyKBtCkXNvC8YJ04nIbZuR/15M=";
   };
 
-  vendorHash = "sha256-Qn8JFzrLCUrr6WGvVmaSYC7ooiMGl8iPMXkRvALho1A=";
+  vendorHash = "sha256-wCgG6CzxBAvhMICcmDm9a+JdtWs+rf3VU1XAICsc170=";
 
   meta = with lib; {
     description = "System to defeat internet censorship";
