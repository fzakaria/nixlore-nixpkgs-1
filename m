From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/installer: don't enable Pulseaudio
Date: Tue, 03 Sep 2024 09:15:09 +0000
Message-ID: <339209.patch.78d6adf386e1@nixpkgs.nixlore.dev>
In-Reply-To: <339209@nixpkgs.nixlore.dev>
References: <339209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339209/commits/78d6adf386e16acfdf8907b8cd00cd30338d4501
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/installation-cd-graphical-base.nix        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 60df3987b4c0..7f7ab9ede47e 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -32,9 +32,6 @@ with lib;
   # there is no power management backend such as upower).
   powerManagement.enable = true;
 
-  # Enable sound in graphical iso's.
-  hardware.pulseaudio.enable = true;
-
   # VM guest additions to improve host-guest interaction
   services.spice-vdagentd.enable = true;
   services.qemuGuest.enable = true;
