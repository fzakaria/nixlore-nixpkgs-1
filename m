From: "Bruno Pacheco" <spiwocoal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.hydro: change sha256 to hash
Date: Mon, 15 Jul 2024 17:02:00 +0000
Message-ID: <327422.patch.348a4d16b0d4@nixpkgs.nixlore.dev>
In-Reply-To: <327422@nixpkgs.nixlore.dev>
References: <327422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327422/commits/348a4d16b0d47dfc9ee37eb19b2dd42a88f1d8d5
X-GitHub-Login: spiwocoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/hydro.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index c7d174641aac..38e866ef8b33 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -8,7 +8,7 @@ buildFishPlugin rec {
     owner = "jorgebucaran";
     repo = "hydro";
     rev = "bc31a5ebc687afbfb13f599c9d1cc105040437e1";
-    sha256 = "sha256-0MMiM0NRbjZPJLAMDXb+Frgm+du80XpAviPqkwoHjDA=";
+    hash = "sha256-0MMiM0NRbjZPJLAMDXb+Frgm+du80XpAviPqkwoHjDA=";
   };
 
   meta = with lib; {
