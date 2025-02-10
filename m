From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] update vendor hash
Date: Mon, 10 Feb 2025 18:10:41 +0000
Message-ID: <380960.patch.9e85bc78f8e8@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960/commits/9e85bc78f8e8b88b68a43002189dad72b98bf79a
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 9801ee242e99..2acc158929ba 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-MYdLZDkujjYmQTXURwoKVHBLrn1EX4ScZqpiuUEssXo=";
+  cargoHash = "sha256-kTeDRZdwi7hSJbqhv6UJNdbmbDchzsogKn06iyswkHc=";
 
   nativeBuildInputs = [
     pkg-config
