From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] osu-lazer{,-bin}: add Guanran928 as maintainer
Date: Thu, 16 Jan 2025 19:08:13 +0000
Message-ID: <374362.patch.0dd36d97b9b7@nixpkgs.nixlore.dev>
In-Reply-To: <374362@nixpkgs.nixlore.dev>
References: <374362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374362/commits/0dd36d97b9b77a9b7c83d23b9511c881a824f58f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d366b9a6f3b1ddff29291483f6e8ee5874a2e4c4)
---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 1 +
 pkgs/by-name/os/osu-lazer/package.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index 3cecd70c66c4..3489cc28126f 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -42,6 +42,7 @@ let
     maintainers = with lib.maintainers; [
       gepbird
       stepbrobd
+      Guanran928
     ];
     mainProgram = "osu!";
     platforms = [
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 2cbe1e4b957c..eddb2a74cbc2 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -106,6 +106,7 @@ buildDotnetModule rec {
     maintainers = with lib.maintainers; [
       gepbird
       thiagokokada
+      Guanran928
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "osu!";
