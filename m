From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kotatogram-desktop: 0-unstable-2024-09-27 -> 1.4.9-unstable-2024-09-27
Date: Tue, 29 Oct 2024 00:16:29 +0000
Message-ID: <351995.patch.6e267d9ce476@nixpkgs.nixlore.dev>
In-Reply-To: <351995@nixpkgs.nixlore.dev>
References: <351995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351995/commits/6e267d9ce476cb7e65517bd76bbeeac78a0d3658
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixing version
---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 28902170c615..f0c3b4e98721 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -45,7 +45,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "kotatogram-desktop";
-  version = "0-unstable-2024-09-27";
+  version = "1.4.9-unstable-2024-09-27";
 
   src = fetchFromGitHub {
     owner = "kotatogram";
