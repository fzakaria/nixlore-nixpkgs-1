From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] babeltrace: 1.5.8 -> 1.5.11
Date: Fri, 02 Feb 2024 01:30:52 +0000
Message-ID: <285681.patch.9db76798e907@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681/commits/9db76798e907d22425df7324e30fcbc7c4faf574
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/babeltrace/v1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/babeltrace/v1.nix b/pkgs/development/tools/misc/babeltrace/v1.nix
index e74938de4aca..7781ea056272 100644
--- a/pkgs/development/tools/misc/babeltrace/v1.nix
+++ b/pkgs/development/tools/misc/babeltrace/v1.nix
@@ -5,8 +5,8 @@
 
 callPackage ./common.nix
 {
-  version = "1.5.8";
-  hash = "sha256-n3ov/MfxG0oVZQAwo1KlnZctfTdODkxelRUcD4C02qw=";
+  version = "1.5.11";
+  hash = "sha256-kreCyByYgWhEhRXulVithOweVhadat3ZmsbbbcUYKN8=";
 }
 {
   pname = "babeltrace";
