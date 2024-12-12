From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: Must disable secure boot on UEFI installs
Date: Thu, 12 Dec 2024 00:44:53 +0000
Message-ID: <364406.patch.28a01471eccc@nixpkgs.nixlore.dev>
In-Reply-To: <364406@nixpkgs.nixlore.dev>
References: <364406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364406/commits/28a01471eccc4f68e4f61071d91689f4fa39fe3b
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.chapter.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index b927c7c0e877..5322e9f5e598 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -31,6 +31,7 @@ To begin the installation, you have to boot your computer from the install drive
 
      ::: {.note}
      If your computer supports both BIOS and UEFI boot, choose the UEFI option.
+     You will likely need to disable "Secure Boot" to use the UEFI option. The exact steps vary by device manufacturer but generally "Secure Boot" will be listed under "Boot", "Security" or "Advanced" in the BIOS/UEFI menu.
      :::
 
      ::: {.note}
