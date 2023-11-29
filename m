From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update nixos/doc/manual/release-notes/rl-2311.section.md
Date: Wed, 29 Nov 2023 16:10:35 +0000
Message-ID: <270967.patch.2bae6aae50dd@nixpkgs.nixlore.dev>
In-Reply-To: <270967@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967/commits/2bae6aae50dd83047cff98cc84a96b0ce2516bd4
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index ce35eaa651e1..9281c5513de1 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -561,7 +561,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
 
 - Setting `nixpkgs.config` options while providing an external `pkgs` instance
   will now raise an error instead of silently ignoring the options. NixOS
-  modules no longer set `nixpkgs.config` to accomodate this. This specifically
+  modules no longer set `nixpkgs.config` to accommodate this. This specifically
   affects `services.locate`,
   `services.xserver.displayManager.lightdm.greeters.tiny` and
   `programs.firefox` NixOS modules. No manual intervention should be required
