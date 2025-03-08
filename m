From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] librewolf: add fpletz to maintainers
Date: Sat, 08 Mar 2025 08:38:19 +0000
Message-ID: <388153.patch.04ebc42c3551@nixpkgs.nixlore.dev>
In-Reply-To: <388153@nixpkgs.nixlore.dev>
References: <388153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388153/commits/04ebc42c3551a2785af94cb54f9337726f877ead
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/librewolf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index 0f6642b4ee32..e8ca16d5a5c1 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -31,6 +31,7 @@ in
     maintainers = with lib.maintainers; [
       squalus
       dwrege
+      fpletz
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.buildPlatform.is32bit;
