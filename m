From: "Lucy" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update top-level.nix
Date: Thu, 21 Nov 2024 08:43:17 +0000
Message-ID: <357824.patch.557b10ec6433@nixpkgs.nixlore.dev>
In-Reply-To: <357824@nixpkgs.nixlore.dev>
References: <357824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357824/commits/557b10ec6433257171588440d8f9d25218ed5ac0
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index de37a1753133..06a35c19c510 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -137,7 +137,7 @@ in
       description = ''
        If enabled, this option copies the NixOS 
        configuration file (usually {file}/etc/nixos/configuration.nix) 
-       and links it from the resulting system (resulting in {file}/run/current-system/configuration.nix). 
+       and links it from the resulting system ({file} to /run/current-system/configuration.nix). 
        Note that only this single file is copied, even if it imports others.
        Warning: This feature cannot be used when the system is configured as a flake. 
       '';
