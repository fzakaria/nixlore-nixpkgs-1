From: "Nicodemus Paradiso" <nicodemus26@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Remove spurious comments
Date: Wed, 21 May 2025 21:58:37 +0000
Message-ID: <409562.patch.6987ea9b63cd@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/6987ea9b63cd5fe8885e644c12a4712ec0b28c42
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
index 8be5a8af768b..71cfa153ce9d 100644
--- a/pkgs/by-name/ni/niimprint/package.nix
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -10,8 +10,8 @@ python3.pkgs.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AndBondStyle";
     repo = "niimprint";
-    rev = "be39f68c16a5a7dc1b09bb173700d0ee1ec9cb66"; # Or a specific commit hash
-    sha256 = "sha256-+YISYchdqeVKrQ0h2cj5Jy2ezMjnQcWCCYm5f95H9dI="; # Needs to be updated
+    rev = "be39f68c16a5a7dc1b09bb173700d0ee1ec9cb66";
+    hash = "sha256-+YISYchdqeVKrQ0h2cj5Jy2ezMjnQcWCCYm5f95H9dI=";
   };
 
   format = "pyproject";
