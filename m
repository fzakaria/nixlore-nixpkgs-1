From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Update nixos/lib/make-disk-image.nix
Date: Thu, 12 Dec 2024 08:39:42 +0000
Message-ID: <364509.patch.d26e184c3c1c@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509/commits/d26e184c3c1cb4195aea08a5b2f8b5dbd1fae89f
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
 
