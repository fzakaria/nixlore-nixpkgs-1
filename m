From: "Jonas Sander" <29028262+Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Remove unnecessary description line.
Date: Fri, 09 May 2025 15:00:23 +0000
Message-ID: <405610.patch.998fe3a6473c@nixpkgs.nixlore.dev>
In-Reply-To: <405610@nixpkgs.nixlore.dev>
References: <405610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405610/commits/998fe3a6473c6373306895b3d0cd11698b6141c1
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 87734ba3e80f..adcf95671354 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -373,7 +373,6 @@ in
       description = ''
         The package derivation for the `paperless-manage` wrapper script.
         Useful for other modules that need to add this specific script to a service's PATH.
-        This is automatically set when `services.paperless.enable` is true.
       '';
     };
   };
