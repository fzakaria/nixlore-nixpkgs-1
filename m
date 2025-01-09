From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.tensorboard: fix build
Date: Thu, 09 Jan 2025 15:33:00 +0000
Message-ID: <372406.patch.8f24cd47fc4f@nixpkgs.nixlore.dev>
In-Reply-To: <372406@nixpkgs.nixlore.dev>
References: <372406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372406/commits/8f24cd47fc4f7f4f1bde0132be193a4465b98ead
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides the dead battery imghdr.
---
 pkgs/development/python-modules/tensorboard/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index d6801aa6d629..685aba22686b 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -12,6 +12,7 @@
   absl-py,
   google-auth-oauthlib,
   setuptools,
+  standard-imghdr,
   tensorboard-data-server,
   tensorboard-plugin-wit,
   tensorboard-plugin-profile,
@@ -47,6 +48,7 @@ buildPythonPackage rec {
     numpy
     protobuf
     setuptools
+    standard-imghdr
     tensorboard-data-server
     tensorboard-plugin-profile
     tensorboard-plugin-wit
