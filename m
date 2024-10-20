From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/installation-device: set `openssh.authorizedKeysInHomedir`
Date: Sun, 20 Oct 2024 21:17:43 +0000
Message-ID: <350097.patch.06a8d80d6c08@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097/commits/06a8d80d6c08f827ffdd325f7c1cd1e81c4a3b5a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/installation-device.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index a4e5a4aac790..dd5c8ffe5ead 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -75,6 +75,7 @@ with lib;
     # mounting the storage in a different system.
     services.openssh = {
       enable = mkDefault true;
+      authorizedKeysInHomedir = mkDefault true;
       settings.PermitRootLogin = mkDefault "yes";
     };
 
