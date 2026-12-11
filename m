From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] d2: add terlar to maintainers
Date: Fri, 11 Dec 2026 19:55:56 +0000
Message-ID: <600987.patch.5f763f95d61c@nixpkgs.nixlore.dev>
In-Reply-To: <600987@nixpkgs.nixlore.dev>
References: <600987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600987/commits/5f763f95d61c2e873218624010fc38e0d154b2aa
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211195556.rk5ps7hm7JoFnMGE3hhtKdk621LyeB9VolbyuSIJ6sk@z>

---
 pkgs/by-name/d2/d2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 1c27451a4f27..e8a11b8e50ec 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -67,6 +67,7 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       kashw2
+      terlar
     ];
   };
 })
