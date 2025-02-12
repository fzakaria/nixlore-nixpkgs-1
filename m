From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/66] nixos/bepasty: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:39 +0000
Message-ID: <381524.patch.69c43ee012c8@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/69c43ee012c840134fe55ba990b2484f6099b762
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bepasty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/bepasty.nix b/nixos/modules/services/misc/bepasty.nix
index d890fe507ae7..b9ab598d93dd 100644
--- a/nixos/modules/services/misc/bepasty.nix
+++ b/nixos/modules/services/misc/bepasty.nix
@@ -64,7 +64,7 @@ in
                   description = ''
                     Extra configuration for bepasty server to be appended on the
                     configuration.
-                    see https://bepasty-server.readthedocs.org/en/latest/quickstart.html#configuring-bepasty
+                    see <https://bepasty-server.readthedocs.org/en/latest/quickstart.html#configuring-bepasty>
                     for all options.
                   '';
                   default = "";
