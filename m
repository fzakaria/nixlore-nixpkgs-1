From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] animeko: fix
Date: Tue, 01 Jul 2025 19:17:19 +0000
Message-ID: <421588.patch.4d07773b8fb9@nixpkgs.nixlore.dev>
In-Reply-To: <421588@nixpkgs.nixlore.dev>
References: <421588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421588/commits/4d07773b8fb993a5c4a803de4033758e55535faf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animeko/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 6e82bdb631b8..df57d3a8209b 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -209,6 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
     "libFLAC.so.12"
     "libtheoradec.so.1"
     "libtheoraenc.so.1"
+    "libxml2.so.2"
   ];
 
   dontWrapQtApps = true;
