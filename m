From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimgolf: add abbrev to Gemfile
Date: Sun, 26 Jan 2025 23:13:32 +0000
Message-ID: <377157.patch.676b86b66129@nixpkgs.nixlore.dev>
In-Reply-To: <377157@nixpkgs.nixlore.dev>
References: <377157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377157/commits/676b86b661290edb144550ea048b3d12bf9b1f35
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes warning with Ruby 3.3, since abbrev is being removed from the
standard library in 3.4.
---
 pkgs/games/vimgolf/Gemfile      | 1 +
 pkgs/games/vimgolf/Gemfile.lock | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/games/vimgolf/Gemfile b/pkgs/games/vimgolf/Gemfile
index a375239ffc82..8eec416f95c9 100644
--- a/pkgs/games/vimgolf/Gemfile
+++ b/pkgs/games/vimgolf/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'vimgolf'
+gem 'abbrev'
diff --git a/pkgs/games/vimgolf/Gemfile.lock b/pkgs/games/vimgolf/Gemfile.lock
index 9eaf1172d05e..8ac85af51d11 100644
--- a/pkgs/games/vimgolf/Gemfile.lock
+++ b/pkgs/games/vimgolf/Gemfile.lock
@@ -1,6 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    abbrev (0.1.2)
     highline (2.0.3)
     json_pure (2.6.1)
     thor (1.2.1)
@@ -13,6 +14,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  abbrev
   vimgolf
 
 BUNDLED WITH
