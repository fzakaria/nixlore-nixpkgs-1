From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/66] nixos/glances: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:54 +0000
Message-ID: <381524.patch.7b8c8aee2cb2@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/7b8c8aee2cb27e61339ee2690a4e1d65caf88f05
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/glances.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
index fd976ce2f060..76f3a8f34e78 100644
--- a/nixos/modules/services/monitoring/glances.nix
+++ b/nixos/modules/services/monitoring/glances.nix
@@ -57,7 +57,7 @@ in
       description = ''
         Extra command-line arguments to pass to glances.
 
-        See https://glances.readthedocs.io/en/latest/cmds.html for all available options.
+        See <https://glances.readthedocs.io/en/latest/cmds.html> for all available options.
       '';
     };
   };
