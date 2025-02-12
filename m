From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/66] nixos/firewall: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:09 +0000
Message-ID: <381524.patch.3a4294eaf47a@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/3a4294eaf47ab867514da8cb63ea0b6ab7c8fc0e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index bf3119292eee..af41f49ac554 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -245,7 +245,7 @@ in
 
           Loading of helpers is recommended to be done through the
           CT target.  More info:
-          https://home.regit.org/netfilter-en/secure-use-of-helpers/
+          <https://home.regit.org/netfilter-en/secure-use-of-helpers/>
         '';
       };
 
