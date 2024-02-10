From: "Toaster" <104159340+Meliketoaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update pkgs/by-name/se/sesh/package.nix
Date: Sat, 10 Feb 2024 18:41:39 +0000
Message-ID: <287838.patch.def6b7e0ada7@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/def6b7e0ada781979e1c02197c783ff3e6e35347
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ligthiago <142721811+Ligthiago@users.noreply.github.com>
---
 pkgs/by-name/se/sesh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index bc3b22a81017..00b67c5e1f97 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "sesh";
-  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "joshmedeski";
