From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] WIP: use ref that enables more extensive traces
Date: Mon, 10 Feb 2025 18:10:45 +0000
Message-ID: <380960.patch.a17f2eb24a1e@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960/commits/a17f2eb24a1eac44851fb4dc2a0b8701c007132f
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index ece428d00557..b54302b2f106 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sequoia-sq";
-  version = "1.2.0";
+  version = "4693a2d74bc4f2b7c223beab3118a7db006db979";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-sq";
-    rev = "v${version}";
-    hash = "sha256-8vOlgqFt9kMTG8ENW9I24YNsrKdhwFnhvF3srdpm/zY=";
+    rev = "${version}";
+    hash = "sha256-gBrslfaOM6eyq8Z6wBdYI+n7VFeJ/IN+3on3dtvcMCU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-kTeDRZdwi7hSJbqhv6UJNdbmbDchzsogKn06iyswkHc=";
+  cargoHash = "sha256-tATxGaoF/+cUDywvlnW1N2sKo/FbKhJM7yUb74mxB5s=";
 
   nativeBuildInputs = [
     pkg-config
