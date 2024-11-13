From: "Romain Gautier" <mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php83Packages.castor: 0.18.2 -> 0.20.0
Date: Wed, 13 Nov 2024 16:04:58 +0000
Message-ID: <355696.patch.0b609ebe3e3a@nixpkgs.nixlore.dev>
In-Reply-To: <355696@nixpkgs.nixlore.dev>
References: <355696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355696/commits/0b609ebe3e3a60fb3b7941807c702fd597a8f645
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Romain Gautier <mail@romain.sh>
---
 pkgs/development/php-packages/castor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
index 0cdb680def16..1a85238782fd 100644
--- a/pkgs/development/php-packages/castor/default.nix
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -9,16 +9,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "castor";
-  version = "0.18.2";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "jolicode";
     repo = "castor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-f+vz3SFXnZS67dyHQyycONBtfydMVh2XjB/4r9QIak8=";
+    hash = "sha256-/ceWw2/ct0+89XKgLzNywkd7/tIYI1+k1h05c6vaqIU=";
   };
 
-  vendorHash = "sha256-U/L+iJ/DKCiUEbSUc/BgYeKakv0BdK6Eq5BJjtwb1Yk=";
+  vendorHash = "sha256-w8CyN3iLgC8seN01yC8ikQQs773A/rT3z5n+emEKqDE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
