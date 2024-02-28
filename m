From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn: fix version string
Date: Wed, 28 Feb 2024 15:45:15 +0000
Message-ID: <292108.patch.25ce207a6232@nixpkgs.nixlore.dev>
In-Reply-To: <292108@nixpkgs.nixlore.dev>
References: <292108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292108/commits/25ce207a6232a257598f8c92e08ce95a5572cec0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a tagged release - https://git.sr.ht/~rabbits/uxn/log/1.0 -, the
version string should start with it.
---
 pkgs/by-name/ux/uxn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index 389c8dd77c78..2dc429a126bd 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxn";
-  version = "0-unstable-2024-02-15";
+  version = "1.0-unstable-2024-02-15";
 
   src = fetchFromSourcehut {
     owner = "~rabbits";
