From: "Philipp Joram" <mail@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] agdaPackages.cubical: add maintainer phijor
Date: Mon, 12 Feb 2024 10:28:25 +0000
Message-ID: <288262.patch.54c160c74ff2@nixpkgs.nixlore.dev>
In-Reply-To: <288262@nixpkgs.nixlore.dev>
References: <288262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288262/commits/54c160c74ff215bb974e52704d403a4d2b77834c
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 9293c09a369c..3747535bec9d 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -26,6 +26,6 @@ mkDerivation rec {
     homepage = src.meta.homepage;
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ alexarice ryanorendorff ncfavier ];
+    maintainers = with maintainers; [ alexarice ryanorendorff ncfavier phijor ];
   };
 }
