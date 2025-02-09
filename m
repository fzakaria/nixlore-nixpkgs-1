From: "Marvin Dostal" <maffinmaffinmaffinmaffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages: Add debug
Date: Sun, 09 Feb 2025 21:48:52 +0000
Message-ID: <380733.patch.10f62108bca9@nixpkgs.nixlore.dev>
In-Reply-To: <380733@nixpkgs.nixlore.dev>
References: <380733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380733/commits/10f62108bca9a922814815d4313f08dc93a5b8e5
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 49fd9c7ece37..59ff3ec3f7d9 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -788,6 +788,17 @@
     };
     version = "3.3.4";
   };
+  debug = {
+    dependencies = ["irb" "reline"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "sha256-EeKMp0h1l55hJEQQTzlyvV/7nnkXmQfXrUbbpEvS56Q=";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
   dentaku = {
     dependencies = ["concurrent-ruby"];
     groups = ["default"];
