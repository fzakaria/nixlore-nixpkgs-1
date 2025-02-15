From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whisper-cpp: remove unused `lib.*`` funcs
Date: Sat, 15 Feb 2025 19:17:18 +0000
Message-ID: <382394.patch.be518746edae@nixpkgs.nixlore.dev>
In-Reply-To: <382394@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394/commits/be518746edae8c544a1671e3bca49aa62a9937cd
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 8d6ca3456936..59d6c4d09837 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -44,8 +44,6 @@ let
     cmakeFeature
     optional
     optionals
-    optionalString
-    forEach
     ;
 
   darwinBuildInputs = [ apple-sdk_11 ];
