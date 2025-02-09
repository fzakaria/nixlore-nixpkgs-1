From: "joyanhui" <joyanhui@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] another-redis-desktop-manager: Fixed an issue with Bot-wxt1221 in PR: delete the useless sourceRoot line
Date: Sun, 09 Feb 2025 08:46:59 +0000
Message-ID: <380564.patch.e11bb73fbf1b@nixpkgs.nixlore.dev>
In-Reply-To: <380564@nixpkgs.nixlore.dev>
References: <380564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380564/commits/e11bb73fbf1b96b85d1f4b48a429ef2fb73659ff
X-GitHub-Login: joyanhui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/another-redis-desktop-manager/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/another-redis-desktop-manager/package.nix b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
index 800065a2f985..8a388a656ddb 100644
--- a/pkgs/by-name/an/another-redis-desktop-manager/package.nix
+++ b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
@@ -56,7 +56,6 @@ if stdenv.hostPlatform.isDarwin then
       src
       meta
       ;
-    sourceRoot = ".";
     nativeBuildInputs = [ undmg ];
     installPhase = ''
       runHook preInstall
