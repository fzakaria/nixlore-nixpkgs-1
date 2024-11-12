From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcode-intel: 20241029 -> 20241112
Date: Tue, 12 Nov 2024 23:32:40 +0000
Message-ID: <355551.patch.1ad84cc52331@nixpkgs.nixlore.dev>
In-Reply-To: <355551@nixpkgs.nixlore.dev>
References: <355551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355551/commits/1ad84cc52331c9ff06ee8e379ce28dc09fe18b8b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/blob/microcode-20241112/releasenote.md

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 2bdf3a8fd9e22afb375f38d3c286e18877eb6e1b)
---
 pkgs/os-specific/linux/microcode/intel.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
index 5103437ccb53..778ffdcf61e5 100644
--- a/pkgs/os-specific/linux/microcode/intel.nix
+++ b/pkgs/os-specific/linux/microcode/intel.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microcode-intel";
-  version = "20241029";
+  version = "20241112";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "Intel-Linux-Processor-Microcode-Data-Files";
     rev = "microcode-${version}";
-    hash = "sha256-iS7OSWjAYBRHP7X1C+DiMwX2xudA6tXX6cEv/IcICxc=";
+    hash = "sha256-dvXt4SX/90oFM4GR9R7C2udhZ+plxnabOZpbtwN3V8Q=";
   };
 
   nativeBuildInputs = [ iucode-tool libarchive ];
