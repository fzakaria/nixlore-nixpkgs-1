From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/graphical: don't enable Pulseaudio
Date: Tue, 03 Sep 2024 09:15:08 +0000
Message-ID: <339209.patch.644cf688b3bf@nixpkgs.nixlore.dev>
In-Reply-To: <339209@nixpkgs.nixlore.dev>
References: <339209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339209/commits/644cf688b3bf446ff03820c5d383853699f2dfba
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/graphical.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index ae8b0895a5ac..f96b11b35367 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -14,8 +14,5 @@
     libinput.enable = true; # for touchpad support on many laptops
   };
 
-  # Enable sound in virtualbox appliances.
-  hardware.pulseaudio.enable = true;
-
   environment.systemPackages = [ pkgs.mesa-demos pkgs.firefox ];
 }
