From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruler: 2.4.1 -> 2.5.0
Date: Wed, 15 Nov 2023 18:17:46 +0000
Message-ID: <267715.patch.7e47efc67d5a@nixpkgs.nixlore.dev>
In-Reply-To: <267715@nixpkgs.nixlore.dev>
References: <267715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267715/commits/7e47efc67d5a6f19fdb3cccdd6fb7db49f487432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ruler/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ruler/default.nix b/pkgs/tools/security/ruler/default.nix
index 6389c0eac041..b1d8c3aced6f 100644
--- a/pkgs/tools/security/ruler/default.nix
+++ b/pkgs/tools/security/ruler/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "ruler";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "sensepost";
     repo = pname;
     rev = version;
-    hash = "sha256-cEYpK1LB9b65xr6MCMax1vUtSWefjJdXNs4sPgx65d0=";
+    hash = "sha256-m41U24OoUV1ubxvZBfaANGs58o+4q7XveR+Jq38/swQ=";
   };
 
-  vendorHash = "sha256-ITd3cvZmRBWK3922dDRvNHNH8KzHoVfIQI6S318ibxA=";
+  vendorHash = "sha256-z9SKDpkDFsDVMvyaTAtB8tTcXsgVYU+Ql4QlyfeRhZM=";
 
   meta = with lib; {
     description = "Tool to abuse Exchange services";
