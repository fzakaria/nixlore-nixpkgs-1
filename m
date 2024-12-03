From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.rails-html-sanitizer: 1.6.0 -> 1.6.1
Date: Tue, 03 Dec 2024 18:09:50 +0000
Message-ID: <361503.patch.886af9cde4db@nixpkgs.nixlore.dev>
In-Reply-To: <361503@nixpkgs.nixlore.dev>
References: <361503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361503/commits/886af9cde4dbde4ccad7cad2ea6c87f666e5930a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-53985, CVE-2024-53986, CVE-2024-53987, CVE-2024-53988 and CVE-2024-53989.
https://discuss.rubyonrails.org/t/rails-html-sanitizer-v1-6-1-addresses-multiple-cves/88092

https://github.com/rails/rails-html-sanitizer/releases/tag/v1.6.1
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index dcaa14483eaf..40f4e0f646cf 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2915,10 +2915,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1pm4z853nyz1bhhqr7fzl44alnx4bjachcr6rh6qjj375sfz3sc6";
+      sha256 = "1w6bqm8d3afc66ff6npnsc2d8ky552n6qzwwwc1bh0wz6c8gplp3";
       type = "gem";
     };
-    version = "1.6.0";
+    version = "1.6.1";
   };
   railties = {
     dependencies = ["actionpack" "activesupport" "irb" "rackup" "rake" "thor" "zeitwerk"];
