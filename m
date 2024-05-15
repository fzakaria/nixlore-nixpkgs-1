From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kresd: add link to upstream doc
Date: Wed, 15 May 2024 11:18:57 +0000
Message-ID: <311915.patch.e2bfd6e9c387@nixpkgs.nixlore.dev>
In-Reply-To: <311915@nixpkgs.nixlore.dev>
References: <311915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311915/commits/e2bfd6e9c38764eb7161b936124575b5c4ce12f5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index d295e40f3922..3dbd5203094c 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -65,6 +65,7 @@ in {
       default = "";
       description = ''
         Extra lines to be added verbatim to the generated configuration file.
+        See upstream documentation <https://www.knot-resolver.cz/documentation/stable/config-overview.html> for more details.
       '';
     };
     listenPlain = mkOption {
