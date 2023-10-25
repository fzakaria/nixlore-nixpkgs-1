From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/sudo-rs: Clarify `security.sudo-rs.enable`'s description
Date: Wed, 25 Oct 2023 23:55:13 +0000
Message-ID: <263471.patch.f5d059b1f5f7@nixpkgs.nixlore.dev>
In-Reply-To: <263471@nixpkgs.nixlore.dev>
References: <263471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471/commits/f5d059b1f5f7aae83a3dfc292367961152cce6c4
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
