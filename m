From: "Morgenkaff" <mail@morgenkaff.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/applications/office/nanonote/default.nix
Date: Sat, 20 Jan 2024 11:21:33 +0000
Message-ID: <282307.patch.b700febcd198@nixpkgs.nixlore.dev>
In-Reply-To: <282307@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307/commits/b700febcd19823ccc9cd07aa7209bc8141ffcd8a
X-GitHub-Login: Morgenkaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

small formatting change

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/office/nanonote/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
index 283eab5403b1..4e9bdcb5661b 100644
--- a/pkgs/applications/office/nanonote/default.nix
+++ b/pkgs/applications/office/nanonote/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     qtbase
     qttools
-
   ];
 
   buildPhase = ''
