From: "Avraham Appel" <aappel248@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rubyPackages.taglib-ruby: use taglib v2
Date: Tue, 01 Apr 2025 02:39:10 +0000
Message-ID: <395060.patch.c37b519df245@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060/commits/c37b519df245153d044e481ece2755b97cdf2263
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index b31536beeaa6..cd07224abaf9 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -79,7 +79,7 @@
   libvirt,
   glib,
   vips,
-  taglib_1,
+  taglib,
   libopus,
   linux-pam,
   libidn,
@@ -1104,7 +1104,7 @@ in
   };
 
   taglib-ruby = attrs: {
-    buildInputs = [ taglib_1 ];
+    buildInputs = [ taglib ];
   };
 
   timfel-krb5-auth = attrs: {
