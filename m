From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: install ktexteditor explicitly
Date: Mon, 23 Jun 2025 17:38:04 +0000
Message-ID: <419329.patch.8884e1b147a1@nixpkgs.nixlore.dev>
In-Reply-To: <419329@nixpkgs.nixlore.dev>
References: <419329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419329/commits/8884e1b147a1394a5c9b4cc5c3c3a48abd3fbe70
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #419327
---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index c70bb52966c0..8d668236bff6 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -166,6 +166,7 @@ in
             gwenview
             okular
             kate
+            ktexteditor # provides elevated actions for kate
             khelpcenter
             dolphin
             baloo-widgets # baloo information in Dolphin
