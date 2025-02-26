From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomi: 1.5.0 -> 1.5.1
Date: Wed, 26 Feb 2025 08:02:17 +0000
Message-ID: <385194.patch.039c7dff2e96@nixpkgs.nixlore.dev>
In-Reply-To: <385194@nixpkgs.nixlore.dev>
References: <385194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385194/commits/039c7dff2e965dd5c07b3a83bbe6e6ad1e27c127
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index fd4697a678c9..51a3f85ddd1e 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "gomi";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "b4b4r07";
     repo = "gomi";
     tag = "v${version}";
-    hash = "sha256-vUHMVyaUvMNCLUxPkR+Bk+As2A1W6ePyyuPv3SmM48Y=";
+    hash = "sha256-JTmbToVzxFEQLwGVvDKdgKA4dBn6O+L6hDQJvAvvdwA=";
   };
 
   vendorHash = "sha256-znyk+ffDUo1nOWeM5k/WE2EE9FVvLxXyM/dV8KUSioU=";
