From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] platformsh: add spk as maintainer
Date: Wed, 27 Mar 2024 14:06:10 +0000
Message-ID: <299508.patch.6a10a5f509ce@nixpkgs.nixlore.dev>
In-Reply-To: <299508@nixpkgs.nixlore.dev>
References: <299508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299508/commits/6a10a5f509ce97b96e4a599cef0ae26ecf64b133
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/platformsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
index 38f5784f63f7..9f295ac404a7 100644
--- a/pkgs/by-name/pl/platformsh/package.nix
+++ b/pkgs/by-name/pl/platformsh/package.nix
@@ -36,7 +36,7 @@ php.buildComposerProject (finalAttrs: {
     homepage = "https://github.com/platformsh/legacy-cli";
     license = lib.licenses.mit;
     mainProgram = "platform";
-    maintainers = with lib.maintainers; [ shyim ];
+    maintainers = with lib.maintainers; [ shyim spk ];
     platforms = lib.platforms.all;
   };
 })
