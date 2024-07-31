From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] analyzeMFT: init at 4.0.0
Date: Wed, 31 Jul 2024 15:40:21 +0000
Message-ID: <331325.patch.a20a40283ab4@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/a20a40283ab4031a7638a8510ecca1af697360b3
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format the analyzeMFT package using nixpkgs-fmt.
---
 pkgs/tools/security/analyzeMFT/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
index 5af71c5c15e0..4b2fdbf86e8c 100644
--- a/pkgs/tools/security/analyzeMFT/default.nix
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -1,4 +1,8 @@
-{ lib, python3Packages, fetchFromGitHub }:
+{ lib
+, python3Packages
+, fetchFromGitHub
+,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "analyzeMFT";
