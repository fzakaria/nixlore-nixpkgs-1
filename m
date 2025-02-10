From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sequoia-sq: 1.1.0 -> 1.2.0
Date: Mon, 10 Feb 2025 18:10:40 +0000
Message-ID: <380960.patch.1ee3c6d4c3c1@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960/commits/1ee3c6d4c3c1d6407fc335587a733e004789cf35
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 0eb2017dc08b..9801ee242e99 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sequoia-sq";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-sq";
     rev = "v${version}";
-    hash = "sha256-m6uUqTXswzdtIabNgijdU54VGQSk0SkSqdh+7m1Q7RU=";
+    hash = "sha256-8vOlgqFt9kMTG8ENW9I24YNsrKdhwFnhvF3srdpm/zY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-a+3oKORX88SfMw4/QA6+Ls12koZIw0iadTulCzGlr6U=";
+  cargoHash = "sha256-MYdLZDkujjYmQTXURwoKVHBLrn1EX4ScZqpiuUEssXo=";
 
   nativeBuildInputs = [
     pkg-config
