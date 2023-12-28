From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove myself as maintainer from modules that I don't use anymore
Date: Thu, 28 Dec 2023 16:40:27 +0000
Message-ID: <277366.patch.31d463acd208@nixpkgs.nixlore.dev>
In-Reply-To: <277366@nixpkgs.nixlore.dev>
References: <277366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277366/commits/31d463acd208e8e530a62909f1822f51fa5e46bf
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use neither the modules nor the packages anymore so I cannot really
help much - feel free to ping me though if you have any questions
(especially regarding past changes/decisions).
---
 nixos/modules/services/databases/monetdb.nix | 2 +-
 nixos/modules/services/security/sks.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/monetdb.nix b/nixos/modules/services/databases/monetdb.nix
index 1dddeda0959c..455a85639c6c 100644
--- a/nixos/modules/services/databases/monetdb.nix
+++ b/nixos/modules/services/databases/monetdb.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.monetdb;
 
 in {
-  meta.maintainers = with maintainers; [ StillerHarpo primeos ];
+  meta.maintainers = with maintainers; [ StillerHarpo ];
 
   ###### interface
   options = {
diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
index 7ac5ecec0d82..6e6a729c4bc8 100644
--- a/nixos/modules/services/security/sks.nix
+++ b/nixos/modules/services/security/sks.nix
@@ -10,7 +10,7 @@ let
   '';
 
 in {
-  meta.maintainers = with maintainers; [ primeos calbrecht jcumming ];
+  meta.maintainers = with maintainers; [ calbrecht jcumming ];
 
   options = {
 
