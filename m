From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] Update nixos/lib/make-disk-image.nix
Date: Tue, 10 Dec 2024 14:18:30 +0000
Message-ID: <363935.patch.6df8f8f23a19@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/6df8f8f23a193393d37c740a53ee97735b815bea
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
---
 nixos/lib/make-disk-image.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index e4331db76eab..08b142af7cdc 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -329,7 +329,6 @@ let format' = format; in let
       systemdMinimal
       coreutils
       findutils
-      util-linux
     ]
     ++ lib.optional deterministic gptfdisk);
 
