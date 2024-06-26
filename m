From: "Jdogzz" <jerzor@pacbell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove outdated Steam documentation related to Java
Date: Wed, 26 Jun 2024 01:01:03 +0000
Message-ID: <322532.patch.f84da6205d5b@nixpkgs.nixlore.dev>
In-Reply-To: <322532@nixpkgs.nixlore.dev>
References: <322532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322532/commits/f84da6205d5baabe169ecd85283a00db01e0047d
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #297694.
---
 doc/packages/steam.section.md | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/doc/packages/steam.section.md b/doc/packages/steam.section.md
index c9a09962f62d..4c87eeb81836 100644
--- a/doc/packages/steam.section.md
+++ b/doc/packages/steam.section.md
@@ -40,20 +40,6 @@ Use `programs.steam.enable = true;` if you want to add steam to `systemPackages`
 
     have a look at [this pull request](https://github.com/NixOS/nixpkgs/pull/20269).
 
-- **Java**
-
-  1. There is no java in steam chrootenv by default. If you get a message like:
-
-    ```
-    /home/foo/.local/share/Steam/SteamApps/common/towns/towns.sh: line 1: java: command not found
-    ```
-
-    you need to add:
-
-    ```nix
-    steam.override { withJava = true; }
-    ```
-
 ## steam-run {#sec-steam-run}
 
 The FHS-compatible chroot used for Steam can also be used to run other Linux games that expect a FHS environment. To use it, install the `steam-run` package and run the game with:
