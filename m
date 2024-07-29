From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] fetchbzr: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:04 +0000
Message-ID: <330756.patch.66aabb4b0d14@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/66aabb4b0d144a1f36e35b23f65852246a03d607
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbzr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchbzr/default.nix b/pkgs/build-support/fetchbzr/default.nix
index b7db9e9274da..94eed7c6eea3 100644
--- a/pkgs/build-support/fetchbzr/default.nix
+++ b/pkgs/build-support/fetchbzr/default.nix
@@ -12,4 +12,6 @@ stdenvNoCC.mkDerivation {
   outputHash = sha256;
 
   inherit url rev;
+
+  meta.repository = [ url ];
 }
