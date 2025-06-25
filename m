From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/audit: add grimmauld to maintainers
Date: Wed, 25 Jun 2025 21:30:31 +0000
Message-ID: <420043.patch.cf70c17cf25c@nixpkgs.nixlore.dev>
In-Reply-To: <420043@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043/commits/cf70c17cf25c02877f111077509b6985c65c0e7f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/audit.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
index 6f32a004e635..7f1280060824 100644
--- a/nixos/tests/audit.nix
+++ b/nixos/tests/audit.nix
@@ -1,7 +1,12 @@
+{ lib, ... }:
 {
 
   name = "audit";
 
+  meta = {
+    maintainers = with lib.maintainers; [ grimmauld ];
+  };
+
   nodes = {
     machine =
       { lib, pkgs, ... }:
