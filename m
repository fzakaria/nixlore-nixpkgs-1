From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/traefik: add myself as maintainer
Date: Sun, 25 Feb 2024 21:08:44 +0000
Message-ID: <291432.patch.bef86f07bcc5@nixpkgs.nixlore.dev>
In-Reply-To: <291432@nixpkgs.nixlore.dev>
References: <291432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291432/commits/bef86f07bcc57e186c01c9f3dd8a2fe26ba8f347
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/web-servers/traefik.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 9a441469fd11..a2bbc8405756 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -149,4 +149,6 @@ in {
 
     users.groups.traefik = { };
   };
+
+  meta.maintainers = with lib.maintainers; [ Scrumplex ];
 }
