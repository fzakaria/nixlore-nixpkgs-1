From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] avalonia: remove unnecessary use of sdk_7_0
Date: Mon, 25 Nov 2024 16:15:11 +0000
Message-ID: <359035.patch.29708947b1fb@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/29708947b1fb329b9da0bef47e03b2c8871876f1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bcd669f23f863c223e8fabcf19c595cedcedf921)
---
 pkgs/by-name/av/avalonia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index ebcbc3a9e62f..51b8d41f705b 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -26,8 +26,8 @@ let
   dotnet-sdk =
     with dotnetCorePackages;
     combinePackages [
-      sdk_6_0
       sdk_7_0_1xx
+      runtime_6_0
     ];
 
   npmDepsFile = ./npm-deps.nix;
