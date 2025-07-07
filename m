From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rshim-user-space: 2.2.4 -> 2.4.2
Date: Mon, 07 Jul 2025 07:31:34 +0000
Message-ID: <423129.patch.5afac852f362@nixpkgs.nixlore.dev>
In-Reply-To: <423129@nixpkgs.nixlore.dev>
References: <423129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423129/commits/5afac852f362f037374d59942575c79f8d777595
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From upstream changelog:
* Update bfb-tool - support NIC FW replacing
* Reduce CPU usage by polling optimization
* bfb-install: Support trimmed NIC_FW
* bfdump support
* Use BREADCRUMB.BIT32 to indicate NIC mode
* Added bfb-tool script

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/rs/rshim-user-space/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index 347958bd6d04..e7ae7f02e0c8 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rshim-user-space";
-  version = "2.2.4";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = "rshim-user-space";
     rev = "rshim-${version}";
-    hash = "sha256-z0Uk520vsBERbeVtxBqXPXSWhO0sLD5GCQy1dQsJdEg=";
+    hash = "sha256-J/gCACqpUY+KraVOLWpd+UVyZ1f2o77EfpAgUVtZL9w=";
   };
 
   nativeBuildInputs = [
