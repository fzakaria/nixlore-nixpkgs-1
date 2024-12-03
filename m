From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.rexml: 3.3.6 -> 3.3.9
Date: Tue, 03 Dec 2024 18:32:38 +0000
Message-ID: <361513.patch.81301c73353e@nixpkgs.nixlore.dev>
In-Reply-To: <361513@nixpkgs.nixlore.dev>
References: <361513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361513/commits/81301c73353ed494d1e298f5bbb5883b53f3dfe6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-49761 (only impacts Ruby 3.1).

Changes:
https://github.com/ruby/rexml/releases/tag/v3.3.9
https://github.com/ruby/rexml/releases/tag/v3.3.8
https://github.com/ruby/rexml/releases/tag/v3.3.7
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index dcaa14483eaf..4bf3a92264d2 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3148,10 +3148,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1ik3in0957l9s6iwdm3nsk4za072cj27riiqgpx6zzcd22flbw3s";
+      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
       type = "gem";
     };
-    version = "3.3.6";
+    version = "3.3.9";
   };
   rmagick = {
     dependencies = ["observer" "pkg-config"];
