From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] narsil: 1.3.0-350-ga51756908 -> 7ee652d7a1284002f38ae653a91f17ceae55ba90
Date: Tue, 24 Dec 2024 11:19:35 +0000
Message-ID: <367881.patch.1966965e7d49@nixpkgs.nixlore.dev>
In-Reply-To: <367881@nixpkgs.nixlore.dev>
References: <367881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367881/commits/1966965e7d4923eeb271d9f960310bf0c58965de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index 98c05142a2a7..9c149a58adc1 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "narsil";
-  version = "1.3.0-350-ga51756908";
+  version = "7ee652d7a1284002f38ae653a91f17ceae55ba90";
 
   src = fetchFromGitHub {
     owner = "NickMcConnell";
     repo = "NarSil";
     rev = version;
-    hash = "sha256-kpfgM+FpvSZLrgu6Smbjlr8QfI400+85wqUR+l0AJkA=";
+    hash = "sha256-nIZElKbAYehPz7BUB/uNvni7T2RQNficQfoZdg3W3xM=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
