From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nixos/gotify-server: add maintainer
Date: Wed, 31 Jul 2024 14:23:26 +0000
Message-ID: <331306.patch.b5a051f69490@nixpkgs.nixlore.dev>
In-Reply-To: <331306@nixpkgs.nixlore.dev>
References: <331306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331306/commits/b5a051f69490d32e55f0ac737cad78bc9fcaeb23
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gotify-server.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/gotify-server.nix b/nixos/modules/services/web-apps/gotify-server.nix
index ad1e35437fd8..ca64f43c597f 100644
--- a/nixos/modules/services/web-apps/gotify-server.nix
+++ b/nixos/modules/services/web-apps/gotify-server.nix
@@ -48,4 +48,6 @@ in
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ DCsunset ];
 }
