From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sudo-rs: Removed unused let-binding
Date: Sun, 24 Dec 2023 14:03:47 +0000
Message-ID: <276475.patch.1e9e8a0db0da@nixpkgs.nixlore.dev>
In-Reply-To: <276475@nixpkgs.nixlore.dev>
References: <276475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276475/commits/1e9e8a0db0da8081586f76a14a4bdd51dbbb3322
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leftover from bcc2d1238a1c97347518812f224921d29aa3b3f8
---
 nixos/modules/security/sudo-rs.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index f991675827ef..b4376562c34d 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -6,8 +6,6 @@ let
 
   cfg = config.security.sudo-rs;
 
-  inherit (config.security.pam) enableSSHAgentAuth;
-
   toUserString = user: if (isInt user) then "#${toString user}" else "${user}";
   toGroupString = group: if (isInt group) then "%#${toString group}" else "%${group}";
 
