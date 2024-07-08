From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nebula: add numinit as maintainer
Date: Mon, 08 Jul 2024 08:07:51 +0000
Message-ID: <325459.patch.de5e0cf11be2@nixpkgs.nixlore.dev>
In-Reply-To: <325459@nixpkgs.nixlore.dev>
References: <325459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325459/commits/de5e0cf11be284dde72ff6297fc410a9e74502ab
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain the package and coauthored this module, so should be on it.
:-)
---
 nixos/modules/services/networking/nebula.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index e4539f6a709b..d69af8d16b52 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -269,4 +269,6 @@ in
       ${nameToId netName} = {};
     }) enabledNetworks);
   };
+
+  meta.maintainers = [ numinit ];
 }
