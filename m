From: "bas" <bas@noemail.invalid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove lib.mdDoc and add missing backticks
Date: Fri, 07 Feb 2025 13:03:59 +0000
Message-ID: <380084.patch.f29f4411339c@nixpkgs.nixlore.dev>
In-Reply-To: <380084@nixpkgs.nixlore.dev>
References: <380084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380084/commits/f29f4411339c4f1d472483d627b8b28213e60f93
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/recyclarr.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index 4df6266e70b5..ee3685e8a42c 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -41,7 +41,7 @@ in
           }
         ];
       };
-      description = lib.mdDoc ''
+      description = ''
         Recyclarr YAML configuration as a Nix attribute set.
 
         For detailed configuration options and examples, see the
@@ -55,6 +55,7 @@ in
         systemd.services.recyclarr.serviceConfig.LoadCredential = [
           "radarr-api_key:''${config.sops.secrets.radarr-api_key.path}"
         ];
+        ```
       '';
     };
 
