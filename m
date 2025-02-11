From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cloak: set branch name by literal
Date: Tue, 11 Feb 2025 16:06:14 +0000
Message-ID: <381212.patch.ede6348af68f@nixpkgs.nixlore.dev>
In-Reply-To: <381212@nixpkgs.nixlore.dev>
References: <381212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381212/commits/ede6348af68f867eb6522c4584b272640b7dfc8a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloak/package.nix b/pkgs/by-name/cl/cloak/package.nix
index 152c4921a356..2a4c4c5f80e0 100644
--- a/pkgs/by-name/cl/cloak/package.nix
+++ b/pkgs/by-name/cl/cloak/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "evansmurithi";
-    repo = pname;
+    repo = "cloak";
     rev = "v${version}";
     hash = "sha256-Pd2aorsXdHB1bs609+S5s+WV5M1ql48yIKaoN8SEvsg=";
   };
