From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] OWNERS: Make arianvp owner of Amazon-related things
Date: Mon, 14 Oct 2024 15:00:17 +0000
Message-ID: <348548.patch.862da9d1b017@nixpkgs.nixlore.dev>
In-Reply-To: <348548@nixpkgs.nixlore.dev>
References: <348548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348548/commits/862da9d1b01782e3af801239b753f1887d106c99
X-GitHub-Login: tikisri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 2ad493fbc279..8decab10834d 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -128,6 +128,18 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /nixos/modules/installer/cd-dvd/                @ElvishJerricco
 /nixos/modules/installer/sd-card/
 
+# Amazon
+/nixos/modules/virtualisation/amazon-init.nix     @arianvp
+/nixos/modules/virtualisation/ec2-data.nix        @arianvp
+/nixos/modules/virtualisation/amazon-options.nix  @arianvp
+/nixos/modules/virtualisation/amazon-image.nix    @arianvp
+/nixos/maintainers/scripts/ec2/                   @arianvp
+/nixos/modules/services/misc/amazon-ssm-agent.nix @arianvp
+/nixos/tests/amazon-ssm-agent.nix                 @arianvp
+/nixos/modules/system/boot/grow-partition.nix     @arianvp
+
+
+
 # Updaters
 ## update.nix
 /maintainers/scripts/update.nix   @jtojnar
