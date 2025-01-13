From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.io: 0-unstable-2025-01-12 -> 0-unstable-2025-01-13
Date: Mon, 13 Jan 2025 12:45:42 +0000
Message-ID: <373430.patch.483beec52ff9@nixpkgs.nixlore.dev>
In-Reply-To: <373430@nixpkgs.nixlore.dev>
References: <373430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373430/commits/483beec52ff9096881f4febd8f8cfe02f4b3019a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/buildAstalModule.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index a29c5905db3b..dd6929161031 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -39,7 +39,7 @@ let
       cleanArgs args
       // {
         pname = "astal-${name}";
-        version = "0-unstable-2025-01-12";
+        version = "0-unstable-2025-01-13";
 
         __structuredAttrs = true;
         strictDeps = true;
@@ -47,8 +47,8 @@ let
         src = fetchFromGitHub {
           owner = "Aylur";
           repo = "astal";
-          rev = "6fd7ae514af36ff9baf1209a2eeebd3a26cf94ce";
-          hash = "sha256-IjLW96gjrCAjx/QZOvYyNpoeb53bkOJ6dDQt8ubaMMY=";
+          rev = "cac0fc63bfe098b26753db8262f5d95ac42b281b";
+          hash = "sha256-kNtKWbQ+gMzmAF7KNSZ4Hb8/2cfSNoURCyRSB0nx2I4=";
         };
 
         sourceRoot = "${finalAttrs.src.name}/${sourceRoot}";
