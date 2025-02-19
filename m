From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/flashprog: Add Felix Singer as maintainer
Date: Wed, 19 Feb 2025 21:23:46 +0000
Message-ID: <383481.patch.aa649f54890e@nixpkgs.nixlore.dev>
In-Reply-To: <383481@nixpkgs.nixlore.dev>
References: <383481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383481/commits/aa649f54890ec26028986ea7e6191028758365c5
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/programs/flashprog.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/flashprog.nix b/nixos/modules/programs/flashprog.nix
index 441bcf961a22..d7529575a3d3 100644
--- a/nixos/modules/programs/flashprog.nix
+++ b/nixos/modules/programs/flashprog.nix
@@ -21,4 +21,6 @@ in
     services.udev.packages = [ cfg.package ];
     environment.systemPackages = [ cfg.package ];
   };
+
+  meta.maintainers = with lib.maintainers; [ felixsinger ];
 }
