From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/66] nixos/atticd: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:03 +0000
Message-ID: <381524.patch.237e03101f6a@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/237e03101f6ad2252d4a83f532755c83d9e60a87
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/atticd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/atticd.nix b/nixos/modules/services/networking/atticd.nix
index 3984c434c60e..43d66ef06238 100644
--- a/nixos/modules/services/networking/atticd.nix
+++ b/nixos/modules/services/networking/atticd.nix
@@ -103,7 +103,7 @@ in
       settings = lib.mkOption {
         description = ''
           Structured configurations of atticd.
-          See https://github.com/zhaofengli/attic/blob/main/server/src/config-template.toml
+          See <https://github.com/zhaofengli/attic/blob/main/server/src/config-template.toml>
         '';
         type = format.type;
         default = { };
