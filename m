From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ejabberd: pin to erlang_26
Date: Wed, 25 Dec 2024 13:34:58 +0000
Message-ID: <368120.patch.e58899cdbc17@nixpkgs.nixlore.dev>
In-Reply-To: <368120@nixpkgs.nixlore.dev>
References: <368120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368120/commits/e58899cdbc175df9e21537e2484d6c06ff2c96a0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended at https://docs.ejabberd.im/admin/install/source/
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bf064daba99..40393ac6e1bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18765,6 +18765,10 @@ with pkgs;
     libsoup = libsoup_3;
   };
 
+  ejabberd = callPackage ../by-name/ej/ejabberd/package.nix {
+    erlang = erlang_26;
+  };
+
   wings = callPackage ../by-name/wi/wings/package.nix {
     erlang = erlang_25;
   };
