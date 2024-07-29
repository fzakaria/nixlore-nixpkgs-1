From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] fetchfossil: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:07 +0000
Message-ID: <330756.patch.72c6238202be@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/72c6238202be9529c9bb99fad5a1d8e35cc2f6c7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfossil/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index 3f3bf69db047..36f4cccac15b 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -30,4 +30,6 @@ stdenv.mkDerivation {
 
   inherit url rev;
   preferLocalBuild = true;
+
+  meta.repository = [ url ];
 }
