From: "maeve" <maeve@oa.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] microsoft-edge: add maintainer maeve-oake
Date: Tue, 10 Jun 2025 08:19:13 +0000
Message-ID: <415519.patch.7371ca7d4ef7@nixpkgs.nixlore.dev>
In-Reply-To: <415519@nixpkgs.nixlore.dev>
References: <415519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415519/commits/7371ca7d4ef7b6d6f1fcf889ce1c540c34983753
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b65bca35bd25210888388b295e9078c217ae3f2f)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 8b91f6440bf5..05c8c8727a54 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -290,6 +290,7 @@ stdenv.mkDerivation (finalAttrs: {
       cholli
       ulrikstrid
       emaryn
+      maeve-oake
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
