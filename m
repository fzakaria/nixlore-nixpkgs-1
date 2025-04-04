From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goxlr-utility: 1.1.4 -> 1.2.0
Date: Fri, 04 Apr 2025 13:39:47 +0000
Message-ID: <396032.patch.011a0cad60ba@nixpkgs.nixlore.dev>
In-Reply-To: <396032@nixpkgs.nixlore.dev>
References: <396032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396032/commits/011a0cad60bafdadfd61a5de9697db33b6da1d08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goxlr-utility/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goxlr-utility/package.nix b/pkgs/by-name/go/goxlr-utility/package.nix
index d38d7c6be0a1..c45e3441ff25 100644
--- a/pkgs/by-name/go/goxlr-utility/package.nix
+++ b/pkgs/by-name/go/goxlr-utility/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "goxlr-utility";
-  version = "1.1.4";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "GoXLR-on-Linux";
     repo = "goxlr-utility";
     rev = "v${version}";
-    hash = "sha256-aThIu+3eNHCKS6lsio7cLZeIMg0509qkE0YQ6M6vPAI=";
+    hash = "sha256-FAe5MMyAMBviqzyuVreX2T8ULHS55io8cYrfm8AqjcM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-EhqniqdgD95yUwiaqlA0vtRZfq4cR7wxsGPmjpvzgdI=";
+  cargoHash = "sha256-9aAE4pVv5TbYgdvEf6nCLFk7ZUFJFQZw+kmd4pXV93Y=";
 
   buildInputs = [
     libpulseaudio
