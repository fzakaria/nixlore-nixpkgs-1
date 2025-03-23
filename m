From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "stdenv: add darwin team to darwin bootstrap-tools maintainers"
Date: Sun, 23 Mar 2025 16:46:17 +0000
Message-ID: <392440.patch.fa8dfdf9aeaa@nixpkgs.nixlore.dev>
In-Reply-To: <392440@nixpkgs.nixlore.dev>
References: <392440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392440/commits/fa8dfdf9aeaa4cde0923bd27feb01e954b5353ce
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unjustified premature merge that goes against our guidelines and the
decision of another committer.

This reverts commit 02b79838afe19006be7710f053dac58d1430a02d.
---
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index c8bc46e56c62..75c2af510d54 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -292,6 +292,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    maintainers = lib.teams.darwin.members;
+    maintainers = [ ];
   };
 })
