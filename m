From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangareader: fix running under wayland
Date: Sat, 10 Aug 2024 16:31:12 +0000
Message-ID: <333724.patch.01c1b007cd9a@nixpkgs.nixlore.dev>
In-Reply-To: <333724@nixpkgs.nixlore.dev>
References: <333724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333724/commits/01c1b007cd9a50abd1194e96191b3f38c0e0a9fb
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangareader/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mangareader/package.nix b/pkgs/by-name/ma/mangareader/package.nix
index 456803218816..3ef038be0e79 100644
--- a/pkgs/by-name/ma/mangareader/package.nix
+++ b/pkgs/by-name/ma/mangareader/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
     karchive
     kcoreaddons
     kconfigwidgets
+    qtwayland
   ];
 
   passthru.updateScript = nix-update-script { };
