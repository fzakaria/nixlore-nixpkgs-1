From: "Tatu Argillander" <tatu.argillander@kouralabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vtsls: use src.tag
Date: Tue, 20 May 2025 18:12:40 +0000
Message-ID: <409143.patch.4d5789974d5e@nixpkgs.nixlore.dev>
In-Reply-To: <409143@nixpkgs.nixlore.dev>
References: <409143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409143/commits/4d5789974d5e85c01b9c01b8ec27bfdca7091f80
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtsls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
index e9ec5d3cd2bc..c35f81ce69f1 100644
--- a/pkgs/by-name/vt/vtsls/package.nix
+++ b/pkgs/by-name/vt/vtsls/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "yioneko";
     repo = "vtsls";
-    rev = "server-v${finalAttrs.version}";
+    tag = "server-v${finalAttrs.version}";
     hash = "sha256-vlw84nigvQqRB9OQBxOmrR9CClU9M4dNgF/nrvGN+sk=";
     fetchSubmodules = true;
   };
