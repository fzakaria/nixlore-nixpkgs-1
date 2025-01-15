From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-panel: Remove unused `rust` attribute
Date: Wed, 15 Jan 2025 13:32:41 +0000
Message-ID: <374061.patch.c09f7b4ef177@nixpkgs.nixlore.dev>
In-Reply-To: <374061@nixpkgs.nixlore.dev>
References: <374061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374061/commits/c09f7b4ef1773d967bd6d74f71fa9e1e4db5d60c
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-panel/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
index 4d23173862f8..951c3ef3869f 100644
--- a/pkgs/by-name/co/cosmic-panel/package.nix
+++ b/pkgs/by-name/co/cosmic-panel/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   just,
   pkg-config,
-  rust,
   rustPlatform,
   libglvnd,
   libxkbcommon,
