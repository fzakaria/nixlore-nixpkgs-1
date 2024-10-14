From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OWNERS: Make arianvp owner of Amazon-related things
Date: Mon, 14 Oct 2024 10:23:27 +0000
Message-ID: <348499.patch.23e531fd000c@nixpkgs.nixlore.dev>
In-Reply-To: <348499@nixpkgs.nixlore.dev>
References: <348499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348499/commits/23e531fd000cbbca01bb6ca521deb453bcaabb59
X-GitHub-Login: arianvp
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
