From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thrive: add gamedungeon to maintainers
Date: Mon, 18 May 2026 23:41:59 +0000
Message-ID: <521762.patch.0b7fdf3ef062@nixpkgs.nixlore.dev>
In-Reply-To: <521762@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762/commits/0b7fdf3ef0623e8dac55d91c6702c4763ec44885
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrive/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
index 8a1348c7cfb4..e8e2fe8f5305 100644
--- a/pkgs/by-name/th/thrive/package.nix
+++ b/pkgs/by-name/th/thrive/package.nix
@@ -355,7 +355,10 @@ stdenv.mkDerivation (
         homepage = "https://revolutionarygamesstudio.com/";
         changelog = "https://github.com/Revolutionary-Games/Thrive/releases/tag/v${finalAttrs.version}";
         license = lib.licenses.gpl3Plus;
-        maintainers = with lib.maintainers; [ philocalyst ];
+        maintainers = with lib.maintainers; [
+          gamedungeon
+          philocalyst
+        ];
         mainProgram = "thrive";
         platforms = with lib.platforms; darwin ++ linux;
       };
