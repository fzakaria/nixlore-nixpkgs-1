From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.rexml: 3.3.0 -> 3.3.6
Date: Wed, 28 Aug 2024 21:16:19 +0000
Message-ID: <338032.patch.e3fcd164fa56@nixpkgs.nixlore.dev>
In-Reply-To: <338032@nixpkgs.nixlore.dev>
References: <338032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338032/commits/e3fcd164fa568e3ffb3cbbe83302e6d29f3d4b32
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addressing CVE-2024-41123 & CVE-2024-41946
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 16cbd080d740..05a7be580b0e 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3137,10 +3137,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0428ady49qssmnmwnafzrjvyba8mzbridsgblv7c7kmd0vqgfn99";
+      sha256 = "1ik3in0957l9s6iwdm3nsk4za072cj27riiqgpx6zzcd22flbw3s";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "3.3.6";
   };
   rmagick = {
     dependencies = ["observer" "pkg-config"];
