From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] agorakit: avoid using finalAttrs.pname
Date: Thu, 06 Mar 2025 20:52:02 +0000
Message-ID: <387725.patch.396d33115c6f@nixpkgs.nixlore.dev>
In-Reply-To: <387725@nixpkgs.nixlore.dev>
References: <387725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387725/commits/396d33115c6f3a67d3af9b31e247a8bb6b6df435
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agorakit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index f68fb9393e79..0d23000df9fb 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -10,8 +10,8 @@ php.buildComposerProject2 (finalAttrs: {
   version = "1.9.3";
 
   src = fetchFromGitHub {
-    owner = finalAttrs.pname;
-    repo = finalAttrs.pname;
+    owner = "agorakit";
+    repo = "agorakit";
     tag = finalAttrs.version;
     sha256 = "sha256-mBBl/8nXG3FsMeecbERLyY2tGFhh+5nS8A4nd7HI+8c=";
   };
