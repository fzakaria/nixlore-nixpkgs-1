From: "Laurent Arnoud" <laurent@spkdev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby-packages.rbs: 2.8.4 -> 3.9.0 (NixOS#386606)
Date: Sun, 23 Mar 2025 14:05:57 +0000
Message-ID: <392396.patch.cc3107feb52a@nixpkgs.nixlore.dev>
In-Reply-To: <392396@nixpkgs.nixlore.dev>
References: <392396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392396/commits/cc3107feb52ac5b076da044f031244fda8d9e757
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Laurent Arnoud <laurent@spkdev.net>
---
 pkgs/top-level/ruby-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 76c4efc5ef62..28664c0ae2eb 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3133,14 +3133,15 @@
     version = "7.1.1";
   };
   rbs = {
+    dependencies = ["logger"];
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0dgj5n7rj83981fvrhswfwsh88x42p7r00nvd80hkxmdcjvda2h6";
+      sha256 = "0drs9n5qn9pifmb752kali7r2sv0laclvchahc670phlv21awdqf";
       type = "gem";
     };
-    version = "2.8.4";
+    version = "3.9.0";
   };
   rchardet = {
     groups = ["default"];
