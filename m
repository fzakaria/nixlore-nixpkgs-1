From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ddnet: modernize src
Date: Tue, 25 Feb 2025 14:13:34 +0000
Message-ID: <385026.patch.eeb1ab1688cc@nixpkgs.nixlore.dev>
In-Reply-To: <385026@nixpkgs.nixlore.dev>
References: <385026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385026/commits/eeb1ab1688cc4dc05ffa122d6044745002385e2d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/dd/ddnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index 444991064d42..d4db65ba9c74 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -36,8 +36,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "ddnet";
-    repo = pname;
-    rev = version;
+    repo = "ddnet";
+    tag = version;
     hash = "sha256-R9LXcYM96fibHzpXDWIOSASKIbh+GeiGyz7xVvV2v1Q=";
   };
 
