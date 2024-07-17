From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpustat: 0.02.20 -> 0.02.21
Date: Wed, 17 Jul 2024 18:19:12 +0000
Message-ID: <327989.patch.19421b474517@nixpkgs.nixlore.dev>
In-Reply-To: <327989@nixpkgs.nixlore.dev>
References: <327989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327989/commits/19421b4745175db72e9304fa36880f5abedca36c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/cpustat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/cpustat/default.nix b/pkgs/os-specific/linux/cpustat/default.nix
index 84a4fc53933e..029196a0f976 100644
--- a/pkgs/os-specific/linux/cpustat/default.nix
+++ b/pkgs/os-specific/linux/cpustat/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cpustat";
-  version = "0.02.20";
+  version = "0.02.21";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo ="cpustat";
     rev = "refs/tags/V${version}";
-    hash = "sha256-cdHoo2esm772q782kb7mwRwlPXGDNNLHJRbd2si5g7k=";
+    hash = "sha256-Rxoj2pnQ/tEUzcsFT1F+rU960b4Th3hqZU2YR6YGwZQ=";
   };
 
   buildInputs = [
