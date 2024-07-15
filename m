From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] fixup! nixos/security: add certificates module
Date: Mon, 15 Jul 2024 22:26:47 +0000
Message-ID: <327498.patch.0261bb3006e8@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/0261bb3006e8fbeef11926a6dc0e1f9ff7521cfc
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/certificates/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 1e6fcc8fa6d6..a11418995f9f 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -175,7 +175,7 @@ in
           generated and installed on the host at run time.
         '';
         type = attrsOf (submodule modules.specification);
-        default = [ ];
+        default = { };
       };
 
       # For authority collection to work and delegating certificate & authority
