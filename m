From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-unwrapped: add owners
Date: Fri, 30 May 2025 13:19:38 +0000
Message-ID: <412343.patch.fa7b5cc939db@nixpkgs.nixlore.dev>
In-Reply-To: <412343@nixpkgs.nixlore.dev>
References: <412343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412343/commits/fa7b5cc939db0aae1cf99bb49cea4f0b43d1c910
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the bot does not seem to pick up maintainers for changes to e.g.
`src.json` and so manual review is needed. This should resolve that.
---
 ci/OWNERS                                                   | 1 +
 pkgs/applications/networking/browsers/librewolf/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 716dfd2df5b7..4706aa7cdd28 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -230,6 +230,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /nixos/tests/snapcast.nix @mweinelt
 
 # Browsers
+/pkgs/applications/networking/browsers/librewolf @squalus @DominicWrege @fpletz @LordGrimmauld
 /pkgs/applications/networking/browsers/firefox @mweinelt
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /nixos/tests/chromium.nix @emilylange @networkException
diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index 047af6d1bb6a..0afe9f91657a 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -29,6 +29,7 @@ in
     description = "Fork of Firefox, focused on privacy, security and freedom";
     homepage = "https://librewolf.net/";
     maintainers = with lib.maintainers; [
+      # Also update ci/OWNERS entry when changing maintainers
       squalus
       dwrege
       fpletz
