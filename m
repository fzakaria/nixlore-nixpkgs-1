From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-slim: 22.14.0 -> 22.15.0
Date: Wed, 07 May 2025 01:19:41 +0000
Message-ID: <404801.patch.432423134d89@nixpkgs.nixlore.dev>
In-Reply-To: <404801@nixpkgs.nixlore.dev>
References: <404801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404801/commits/432423134d899b9c9f8f46051f775e22c6964b11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 64e702a527c8..0230c8dafc77 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -17,8 +17,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "22.14.0";
-  sha256 = "c609946bf793b55c7954c26582760808d54c16185d79cb2fb88065e52de21914";
+  version = "22.15.0";
+  sha256 = "1pyrfj8m730zi2b39ybkiq5njxwya5z4znnnakc3mwwj3mnj5i77";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
