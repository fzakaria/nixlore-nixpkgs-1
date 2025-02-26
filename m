From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 10.4.1 -> 10.5.2
Date: Wed, 26 Feb 2025 06:11:34 +0000
Message-ID: <385175.patch.fc4cf06502a8@nixpkgs.nixlore.dev>
In-Reply-To: <385175@nixpkgs.nixlore.dev>
References: <385175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385175/commits/fc4cf06502a8d4582c4d0ed98db36ab69f298bde
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v10.5.0
https://github.com/pnpm/pnpm/releases/tag/v10.5.1
https://github.com/pnpm/pnpm/releases/tag/v10.5.2

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 8b475afebb23..c9bb1ba1a15f 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-hHIWjD4f0L/yh+aUsFP8y78gV5o/+VJrYzO+q432Wo0=";
     };
     "10" = {
-      version = "10.4.1";
-      hash = "sha256-S3Aoh5hplZM9QwCDawTW0CpDvHK1Lk9+k6TKYIuVkZc=";
+      version = "10.5.2";
+      hash = "sha256-eamNqpAki1CBXjFGB5DxGMVv4JkRM3CCbKoBU75tq6U=";
     };
   };
 
