From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] systemd: add sysupdated
Date: Thu, 10 Jul 2025 16:49:29 +0000
Message-ID: <424101.patch.f7080c060690@nixpkgs.nixlore.dev>
In-Reply-To: <424101@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101/commits/f7080c060690365e55364dc5320099bed67f69c8
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 80a9ae1bb550..f30db465560a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -559,6 +559,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonEnable "libiptc" withIptables)
       (lib.mesonEnable "repart" withRepart)
       (lib.mesonEnable "sysupdate" withSysupdate)
+      (lib.mesonEnable "sysupdated" withSysupdate)
       (lib.mesonEnable "seccomp" withLibseccomp)
       (lib.mesonEnable "selinux" withSelinux)
       (lib.mesonEnable "tpm2" withTpm2Tss)
