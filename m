From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/sudo-rs: Clarify `security.sudo-rs.enable`'s description
Date: Sun, 26 Nov 2023 18:58:13 +0000
Message-ID: <270228.patch.9f4b1c3050bf@nixpkgs.nixlore.dev>
In-Reply-To: <270228@nixpkgs.nixlore.dev>
References: <270228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270228/commits/9f4b1c3050bf1d6101d7d2dac3c1a5eb3f4d8642
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5d059b1f5f7aae83a3dfc292367961152cce6c4)
---
 nixos/modules/security/sudo-rs.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 48fb56a046af..0c97b9e1d79a 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -42,7 +42,8 @@ in
     };
 
     enable = mkEnableOption (mdDoc ''
-      the {command}`sudo` command, which allows non-root users to execute commands as root.
+      a memory-safe implementation of the {command}`sudo` command,
+      which allows non-root users to execute commands as root.
     '');
 
     package = mkPackageOption pkgs "sudo-rs" { };
