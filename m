From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] hareThirdParty.hare-png: update for hare-unwrapped
Date: Sat, 25 May 2024 14:05:52 +0000
Message-ID: <314607.patch.9276525fc087@nixpkgs.nixlore.dev>
In-Reply-To: <314607@nixpkgs.nixlore.dev>
References: <314607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314607/commits/9276525fc0872edc4dd602d115624421cfe52dcb
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-png/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-png/default.nix b/pkgs/development/hare-third-party/hare-png/default.nix
index e6a15d740d3c..13ae62ec2b3f 100644
--- a/pkgs/development/hare-third-party/hare-png/default.nix
+++ b/pkgs/development/hare-third-party/hare-png/default.nix
@@ -20,10 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ hare ];
   propagatedBuildInputs = [ hareThirdParty.hare-compress ];
 
-  makeFlags = [
-    "PREFIX=${builtins.placeholder "out"}"
-    "HARECACHE=.harecache"
-  ];
+  makeFlags = [ "PREFIX=${builtins.placeholder "out"}" ];
 
   doCheck = true;
 
