From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/alsa: add rnhmjoj as maintainer
Date: Mon, 06 Jan 2025 10:28:24 +0000
Message-ID: <371385.patch.ac277552dcab@nixpkgs.nixlore.dev>
In-Reply-To: <371385@nixpkgs.nixlore.dev>
References: <371385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371385/commits/ac277552dcabae0a2ddb0992161b53a956042aaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0ee1095295db1defd7f493f14697c77d17d3088)
---
 nixos/modules/services/audio/alsa.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index a40b1c49cd89..a26dc493cdb0 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -434,4 +434,6 @@ in
     };
   };
 
+  meta.maintainers = with lib.maintainers; [ rnhmjoj ];
+
 }
