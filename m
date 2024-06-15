From: "0x5a4" <54070204+0x5a4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zls: add 0x5a4 as maintainer
Date: Sat, 15 Jun 2024 15:28:55 +0000
Message-ID: <320079.patch.8001cc402f61@nixpkgs.nixlore.dev>
In-Reply-To: <320079@nixpkgs.nixlore.dev>
References: <320079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320079/commits/8001cc402f61b8fd6516913a57ec94382455f5e5
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/zls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
index af6e1f5e4342..408bb69f64b6 100644
--- a/pkgs/development/tools/language-servers/zls/default.nix
+++ b/pkgs/development/tools/language-servers/zls/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/zigtools/zls/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/zigtools/zls";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ figsoda moni ];
+    maintainers = with lib.maintainers; [ figsoda moni _0x5a4 ];
     platforms = lib.platforms.unix;
   };
 })
