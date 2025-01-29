From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] can-utils: 2023.03 -> 2025.01
Date: Wed, 29 Jan 2025 00:41:55 +0000
Message-ID: <377655.patch.b3c48dc7df1a@nixpkgs.nixlore.dev>
In-Reply-To: <377655@nixpkgs.nixlore.dev>
References: <377655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377655/commits/b3c48dc7df1a12c3d7240a5c834f32ffddcebd7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/can-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/can-utils/package.nix b/pkgs/by-name/ca/can-utils/package.nix
index 3dd97b7e8f64..8d377fdb3997 100644
--- a/pkgs/by-name/ca/can-utils/package.nix
+++ b/pkgs/by-name/ca/can-utils/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "can-utils";
-  version = "2023.03";
+  version = "2025.01";
 
   src = fetchFromGitHub {
     owner = "linux-can";
     repo = "can-utils";
     rev = "v${version}";
-    hash = "sha256-FaopviBJOmO0lXoJcdKNdtsoaJ8JrFEJGyO1aNBv+Pg=";
+    hash = "sha256-wum0hqPj3rCHHubNsOnj89tvrRQxoXrGQvZFcMKAGME=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
