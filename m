From: "serguei-at-bemaximus" <63605639+serguei-at-bemaximus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ruby-packages.nix
Date: Tue, 17 Oct 2023 13:31:38 +0000
Message-ID: <261645.patch.776282e5e8d4@nixpkgs.nixlore.dev>
In-Reply-To: <261645@nixpkgs.nixlore.dev>
References: <261645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261645/commits/776282e5e8d487b839cab18fdb7b3069e7f781d9
X-GitHub-Login: serguei-at-bemaximus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a gem called `rubocop-rails`
---
 pkgs/top-level/ruby-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index f5aaec79deda..968bcbfaab6c 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3022,6 +3022,17 @@
     };
     version = "1.28.1";
   };
+  rubocop-rails = {
+    dependencies = ["rubocop", "rack", "activesupport"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "fddf8336cdbd18094c5ac841903d0c3106b42d31d68945679b3009df56c1415d";
+      type = "gem";
+    };
+    version = "2.21.2";
+  };
   rubocop-performance = {
     dependencies = ["rubocop" "rubocop-ast"];
     groups = ["default"];
