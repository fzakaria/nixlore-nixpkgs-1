From: "lilly" <li@lly.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nm-file-secret-agent: v1.0.0 -> v1.0.1
Date: Thu, 13 Feb 2025 20:35:14 +0000
Message-ID: <381854.patch.595e25edf63b@nixpkgs.nixlore.dev>
In-Reply-To: <381854@nixpkgs.nixlore.dev>
References: <381854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381854/commits/595e25edf63b116e0d6125f558c3f66b83ff0fa7
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly includes bug-fixes.

Release Notes: https://github.com/lilioid/nm-file-secret-agent/releases/tag/v1.0.1

(cherry picked from commit 87419c8ae5fa4951a5ba6e646d61c7c1b2e21b5e)
---
 pkgs/by-name/nm/nm-file-secret-agent/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nm/nm-file-secret-agent/package.nix b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
index beef2962e903..ac4993ad9af1 100644
--- a/pkgs/by-name/nm/nm-file-secret-agent/package.nix
+++ b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
@@ -9,15 +9,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   name = "nm-file-secret-agent";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "lilioid";
     repo = "nm-file-secret-agent";
     rev = "v${version}";
-    hash = "sha256-5L4bhf6nsINZD+oINC1f71P2cebPG7bzDYtlsU8UMMk=";
+    hash = "sha256-xQWgNxrbpHOfnKXa57cV1F3JmtJcvQsqUfgwfWg5Ni4=";
   };
-  cargoHash = "sha256-SlYz55hc9HEueN7AYVpqadxQjI0hERcdQSJ7rEPnbVE=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Q2RQ6pWYKOr/6nD7PLpTonVldOfyUu2lvwNRAc8zkLg=";
   buildInputs = [ dbus ];
   nativeBuildInputs = [ pkg-config ];
 
