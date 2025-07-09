From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_13/17]_clickhouse:_25.6.4.12_=E2=86=92_25.6.5.41?=
Date: Wed, 09 Jul 2025 16:42:05 +0000
Message-ID: <423835.patch.7faff6ae6955@nixpkgs.nixlore.dev>
In-Reply-To: <423835@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835/commits/7faff6ae6955f77eab9439369597a6dab428b245
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 39c31ea820df..4521e80244a6 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.6.4.12-stable";
-  hash = "sha256-37huf+eOMOUJg7pyoFPzCTlUilI3wnq8D6tcrhC0NUE=";
+  version = "25.6.5.41-stable";
+  hash = "sha256-NIt5JCKXSnJRSjCZskMvRhN8qwCB0aKinOCKXqq5DF0=";
   lts = false;
   nixUpdateExtraArgs = [
     "--version-regex"
