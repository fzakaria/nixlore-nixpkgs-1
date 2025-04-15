From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] smartgit: add `mainProgram`
Date: Tue, 15 Apr 2025 08:35:29 +0000
Message-ID: <398798.patch.3dfe0208c3a8@nixpkgs.nixlore.dev>
In-Reply-To: <398798@nixpkgs.nixlore.dev>
References: <398798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398798/commits/3dfe0208c3a8c42923571dff802eae4270d2fcc6
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index a6c3d9ac231d..c3c907ffc683 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.syntevo.com/smartgit/";
     changelog = "https://www.syntevo.com/smartgit/changelog.txt";
     license = lib.licenses.unfree;
+    mainProgram = "smartgit";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ jraygauthier ];
   };
