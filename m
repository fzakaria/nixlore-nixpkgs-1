From: "Tarow" <niklastasler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: unmark as broken on darwin
Date: Thu, 06 Mar 2025 15:18:19 +0000
Message-ID: <387618.patch.4b6f79551348@nixpkgs.nixlore.dev>
In-Reply-To: <387618@nixpkgs.nixlore.dev>
References: <387618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387618/commits/4b6f79551348ca6dc2fb3a54f12c86b7e15ee04f
X-GitHub-Login: Tarow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index a3271d8ee315..d746cd5bd228 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -111,6 +111,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ jnsgruk ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
