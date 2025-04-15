From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/anubis: add nullcube as maintainer
Date: Tue, 15 Apr 2025 07:45:22 +0000
Message-ID: <398790.patch.a47513760ea7@nixpkgs.nixlore.dev>
In-Reply-To: <398790@nixpkgs.nixlore.dev>
References: <398790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398790/commits/a47513760ea75028c710cde6030c0e22f9b9f0a2
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/anubis.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index e2d9fdc0f290..8bc93f73aa13 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -309,6 +309,9 @@ in
     ) enabledInstances;
   };
 
-  meta.maintainers = with lib.maintainers; [ soopyc ];
+  meta.maintainers = with lib.maintainers; [
+    soopyc
+    nullcube
+  ];
   meta.doc = ./anubis.md;
 }
