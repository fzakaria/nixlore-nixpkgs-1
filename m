From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: 1.20.5-1 -> 1.20.6-0
Date: Tue, 28 Nov 2023 17:14:18 +0000
Message-ID: <270697.patch.82ec744fb7cd@nixpkgs.nixlore.dev>
In-Reply-To: <270697@nixpkgs.nixlore.dev>
References: <270697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270697/commits/82ec744fb7cd9d16f6fef6e2cfa12ec55e697aa8
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v1.20.6-0

https://codeberg.org/forgejo/forgejo/src/commit/4160dcdaafc6e5201f5297606ef6811ee545892d/RELEASE-NOTES.md#1-20-6-0
---
 pkgs/applications/version-management/forgejo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index 18edd594f914..76f7b08bdf60 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -39,14 +39,14 @@ let
 in
 buildGoModule rec {
   pname = "forgejo";
-  version = "1.20.5-1";
+  version = "1.20.6-0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "forgejo";
     repo = "forgejo";
     rev = "v${version}";
-    hash = "sha256-4arWZge+RC2lwa6CQIEsDHo229cElspm0TJo3JHz2WQ=";
+    hash = "sha256-DLWX+eczJAOAYDZs+l9e6UhEqFn1JmzHOdIdl3JaGXA=";
   };
 
   vendorHash = "sha256-dgtZjsLBwblhdge3BvdbK/mN/TeZKps9K5dJbqomtjo=";
