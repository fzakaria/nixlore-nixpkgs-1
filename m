From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-session: add maintainer: HeitorAugustoLN
Date: Mon, 24 Mar 2025 08:37:25 +0000
Message-ID: <392654.patch.2bb6f798c888@nixpkgs.nixlore.dev>
In-Reply-To: <392654@nixpkgs.nixlore.dev>
References: <392654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392654/commits/2bb6f798c888d1057aaa7e0cdb927765f3e84666
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index bd5245e367cf..3f3bf681c7b1 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -73,6 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       a-kenji
       nyabinary
       thefossguy
+      HeitorAugustoLN
     ];
     platforms = lib.platforms.linux;
   };
