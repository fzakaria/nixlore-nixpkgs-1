From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-firmware: add new files from 2024.09
Date: Mon, 14 Oct 2024 04:33:59 +0000
Message-ID: <348430.patch.ab3c6af5902d@nixpkgs.nixlore.dev>
In-Reply-To: <348430@nixpkgs.nixlore.dev>
References: <348430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348430/commits/ab3c6af5902dd96dda939512629c78ddbc23acac
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/sof-firmware/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
index b1ad7ce0410c..35978f1b6692 100644
--- a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
@@ -22,6 +22,7 @@ stdenvNoCC.mkDerivation rec {
     cp -av sof-ace-tplg $out/lib/firmware/intel/sof-ace-tplg
     cp -av sof-ipc4 $out/lib/firmware/intel/sof-ipc4
     cp -av sof-ipc4-tplg $out/lib/firmware/intel/sof-ipc4-tplg
+    cp -av sof-ipc4-lib $out/lib/firmware/intel/sof-ipc4-lib
     runHook postInstall
   '';
 
