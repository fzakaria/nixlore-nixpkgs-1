From: "Laurent Arnoud" <laurent@spkdev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby-packages.ruby-lsp: 0.15.0 -> 0.23.12 (NixOS#386606)
Date: Sun, 23 Mar 2025 14:05:56 +0000
Message-ID: <392396.patch.78675fbb8f82@nixpkgs.nixlore.dev>
In-Reply-To: <392396@nixpkgs.nixlore.dev>
References: <392396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392396/commits/78675fbb8f82785d71bdf0272522c0aa57716523
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Laurent Arnoud <laurent@spkdev.net>
---
 pkgs/top-level/ruby-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index b321a80017f4..76c4efc5ef62 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3443,15 +3443,15 @@
     version = "0.8.2";
   };
   ruby-lsp = {
-    dependencies = ["language_server-protocol" "prism" "sorbet-runtime"];
+    dependencies = ["language_server-protocol" "prism" "rbs" "sorbet-runtime"];
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1548gmj14xrc91lp7yzn0q23g6cjn8r7xfdlv2qarzi9k2a92l5m";
+      sha256 = "0rmqhp7v4k3xdz6d9sbb0xjyk2519zrk8lr3hpyrv9xa9jyxn6hn";
       type = "gem";
     };
-    version = "0.15.0";
+    version = "0.23.12";
   };
   ruby-lxc = {
     groups = ["default"];
