From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pbpctrl: add cafkafk to maintainers
Date: Tue, 26 Nov 2024 13:50:06 +0000
Message-ID: <359291.patch.3f36a03842b5@nixpkgs.nixlore.dev>
In-Reply-To: <359291@nixpkgs.nixlore.dev>
References: <359291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359291/commits/3f36a03842b5f5823f79d546491807c47208b7c5
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bought a pair of pixel bud pros 2, so I'm interested in this
software staying up to date and fixing potential issues.

This also means I'll potentially be pinged on new releases so I can get
them merged quickly.

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/pb/pbpctrl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pb/pbpctrl/package.nix b/pkgs/by-name/pb/pbpctrl/package.nix
index 3269d26a9b61..782fb1ac926b 100644
--- a/pkgs/by-name/pb/pbpctrl/package.nix
+++ b/pkgs/by-name/pb/pbpctrl/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
     description = "Control Google Pixel Buds Pro from the Linux command line";
     homepage = "https://github.com/qzed/pbpctrl";
     license = with licenses; [ asl20 mit ];
-    maintainers = [ maintainers.vanilla ];
+    maintainers = with maintainers; [ vanilla cafkafk ];
     platforms = platforms.linux;
     mainProgram = "pbpctrl";
   };
