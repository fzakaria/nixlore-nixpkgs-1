From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davis: 4.4.2 -> 4.4.3
Date: Mon, 20 May 2024 08:28:06 +0000
Message-ID: <313077.patch.0f0953a56730@nixpkgs.nixlore.dev>
In-Reply-To: <313077@nixpkgs.nixlore.dev>
References: <313077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313077/commits/0f0953a5673096db29c46750bb3ca7d54a4c167e
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/tchapi/davis/releases/tag/v4.4.3
---
 pkgs/by-name/da/davis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
index fc8fb5c9712a..951434cd5505 100644
--- a/pkgs/by-name/da/davis/package.nix
+++ b/pkgs/by-name/da/davis/package.nix
@@ -6,13 +6,13 @@
 
 php.buildComposerProject (finalAttrs: {
   pname = "davis";
-  version = "4.4.2";
+  version = "4.4.3";
 
   src = fetchFromGitHub {
     owner = "tchapi";
     repo = "davis";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oPzMBCOcAJoHni9SO74RuJDEOcVYc4MtO5rGq1E9g3Q=";
+    hash = "sha256-0Km4bLQVfbkr5BL8XY5tM147Sje8hcFOjhCRnXq+4d4=";
   };
 
   vendorHash = "sha256-NOb6rc9jVsf+/RVOW7SLBAJk9SihcRxoepUEGBGLi2w=";
