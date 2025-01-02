From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-packages.prism: 0.24.0 -> 1.3.0 (#369508)
Date: Thu, 02 Jan 2025 12:26:37 +0000
Message-ID: <370214.patch.d1c6a9c6af4a@nixpkgs.nixlore.dev>
In-Reply-To: <370214@nixpkgs.nixlore.dev>
References: <370214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370214/commits/d1c6a9c6af4ae4aa299846a7070a5d25f044434a
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 8e8904bd9a20..13ad49b50b2e 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2753,10 +2753,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0pgxgng905jbhp0pr54w4w2pr4nqcq80ijj48204bj4x4nigj8ji";
+      sha256 = "sRYggpgxsct+bJtGyB/4puNsyz+IjxZEhetzUfOGJzo=";
       type = "gem";
     };
-    version = "0.24.0";
+    version = "1.3.0";
   };
   pry = {
     dependencies = ["coderay" "method_source"];
