From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_16/17]_clickhouse:_25.7.1.3997_=E2=86=92_25.7.2.54?=
Date: Wed, 09 Jul 2025 16:42:08 +0000
Message-ID: <423835.patch.61b49819662d@nixpkgs.nixlore.dev>
In-Reply-To: <423835@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835/commits/61b49819662d057baf7d0460e1d1cca6b323dc4c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 4435b1a7017b..10fca444e116 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.7.1.3997-stable";
-  hash = "sha256-XEVAQrANEIXim1MlOAYEmfwyomGrvsS/mbSKggMkr1k=";
+  version = "25.7.2.54-stable";
+  hash = "sha256-WwrElYPSgcQGGpJ0gUqVrynLQx/kQHHmrTsckiRFm4w=";
   lts = false;
   nixUpdateExtraArgs = [
     "--version-regex"
