From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amdgpu_top: add myself as maintainer
Date: Sun, 16 Feb 2025 18:13:57 +0000
Message-ID: <382631.patch.df8ee4696e0f@nixpkgs.nixlore.dev>
In-Reply-To: <382631@nixpkgs.nixlore.dev>
References: <382631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382631/commits/df8ee4696e0f33601385194ea48ef08ba1676c8f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdgpu_top/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 714a48ce4992..d0d3f84d8ffa 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -56,7 +56,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Umio-Yasuno/amdgpu_top";
     changelog = "https://github.com/Umio-Yasuno/amdgpu_top/releases";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ geri1701 ];
+    maintainers = with lib.maintainers; [
+      geri1701
+      Gliczy
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "amdgpu_top";
   };
