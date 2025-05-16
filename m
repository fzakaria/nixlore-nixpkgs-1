From: "Borja Clemente" <borja.clemente@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add autoenv to modules list
Date: Fri, 16 May 2025 09:30:23 +0000
Message-ID: <407568.patch.4fd9814cc867@nixpkgs.nixlore.dev>
In-Reply-To: <407568@nixpkgs.nixlore.dev>
References: <407568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407568/commits/4fd9814cc867f0df2df3953278835e95831b81b8
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Borja Clemente <borja.clemente@gmail.com>
---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34b590e7021a..773022fb1373 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -160,6 +160,7 @@
   ./programs/arp-scan.nix
   ./programs/atop.nix
   ./programs/ausweisapp.nix
+  ./programs/autoenv.nix
   ./programs/autojump.nix
   ./programs/bandwhich.nix
   ./programs/bash-my-aws.nix
