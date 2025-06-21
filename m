From: "Jakob Kukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/atticd: fix user and group documentation mixup
Date: Sat, 21 Jun 2025 18:21:44 +0000
Message-ID: <418810.patch.db7efc141229@nixpkgs.nixlore.dev>
In-Reply-To: <418810@nixpkgs.nixlore.dev>
References: <418810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418810/commits/db7efc141229fecd2ab14b2d3dbdcdea3526f67c
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/atticd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/atticd.nix b/nixos/modules/services/networking/atticd.nix
index 43d66ef06238..39aef744bd7f 100644
--- a/nixos/modules/services/networking/atticd.nix
+++ b/nixos/modules/services/networking/atticd.nix
@@ -86,7 +86,7 @@ in
 
       user = lib.mkOption {
         description = ''
-          The group under which attic runs.
+          The user under which attic runs.
         '';
         type = types.str;
         default = "atticd";
@@ -94,7 +94,7 @@ in
 
       group = lib.mkOption {
         description = ''
-          The user under which attic runs.
+          The group under which attic runs.
         '';
         type = types.str;
         default = "atticd";
