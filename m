From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] xen: revert minSupportedVersion to the upstream value.
Date: Sat, 28 Sep 2024 22:16:32 +0000
Message-ID: <345192.patch.d2bb9a9ca542@nixpkgs.nixlore.dev>
In-Reply-To: <345192@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192/commits/d2bb9a9ca542aec19fd2ba644ec41e8cd3dd406c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the builder is generic, more people may be using it, so we should try
to keep this value as close to the upstream source of truth as possible.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/build-support/xen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
index 4f5c8fc7508d..044375de0b03 100644
--- a/pkgs/build-support/xen/default.nix
+++ b/pkgs/build-support/xen/default.nix
@@ -112,7 +112,7 @@ let
     ;
 
   # Mark versions older than minSupportedVersion as EOL.
-  minSupportedVersion = "4.17";
+  minSupportedVersion = "4.16";
 
   ## Generic Patch Handling ##
 
