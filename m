From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cloak: use tag attribute for fetchFromGitHub
Date: Tue, 11 Feb 2025 16:06:15 +0000
Message-ID: <381212.patch.283c114f0ed8@nixpkgs.nixlore.dev>
In-Reply-To: <381212@nixpkgs.nixlore.dev>
References: <381212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381212/commits/283c114f0ed889c7ca4aa78f140d4bc49b256a99
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloak/package.nix b/pkgs/by-name/cl/cloak/package.nix
index 2a4c4c5f80e0..801d3ba83783 100644
--- a/pkgs/by-name/cl/cloak/package.nix
+++ b/pkgs/by-name/cl/cloak/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "evansmurithi";
     repo = "cloak";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Pd2aorsXdHB1bs609+S5s+WV5M1ql48yIKaoN8SEvsg=";
   };
 
