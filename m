From: "Patrick Widmer" <patrick.widmer@ergon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hareThirdParty.hare-ssh: 0.24.0 -> 0.24.2
Date: Sat, 22 Feb 2025 10:35:46 +0000
Message-ID: <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
In-Reply-To: <384200@nixpkgs.nixlore.dev>
References: <384200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384200/commits/0867f86054ba7e3dcc28c6e0f81d4605310ba972
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-ssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
index eaa6fece4571..b53400af6886 100644
--- a/pkgs/development/hare-third-party/hare-ssh/default.nix
+++ b/pkgs/development/hare-third-party/hare-ssh/default.nix
@@ -10,7 +10,7 @@ let
   inherit (lib) licenses;
   inherit (lib.maintainers) patwid;
 
-  version = "0.24.0";
+  version = "0.24.2";
 in
 stdenv.mkDerivation {
   pname = "hare-ssh";
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
     owner = "~sircmpwn";
     repo = "hare-ssh";
     rev = version;
-    hash = "sha256-I43TLPoImBsvkgV3hDy9dw0pXVt4ezINnxFtEV9P2/M=";
+    hash = "sha256-koH/M3Izyjz09SO29TF3+zWIgCxwZn024FDQPSLn1FY=";
   };
 
   nativeBuildInputs = [ hareHook ];
