From: "Axel Larsson" <mail@axellarsson.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/tmux-plugins/default.nix
Date: Sat, 20 Jan 2024 17:09:37 +0000
Message-ID: <282379.patch.44dac0666fdc@nixpkgs.nixlore.dev>
In-Reply-To: <282379@nixpkgs.nixlore.dev>
References: <282379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282379/commits/44dac0666fdc3eb741b10fc61097f87060751f40
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bruno BELANYI <bruno@belanyi.fr>
---
 pkgs/misc/tmux-plugins/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c9d842235589..25890f11d817 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -544,7 +544,6 @@ in rec {
       rev = "dd6d01338ac4afeb96542dcf24e4a7fe179b69e6";
       sha256 = "sha256-Tccb4VjdotOSw7flJV4N0H4557NxRhXiCecZBPU9ICQ=";
     };
-
     meta = {
       homepage = "https://github.com/rose-pine/tmux";
       description = "Rosé Pine theme for tmux";
