From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: document tailscale-autoconnect
Date: Fri, 11 Oct 2024 09:00:26 +0000
Message-ID: <347881.patch.233d422887dd@nixpkgs.nixlore.dev>
In-Reply-To: <347881@nixpkgs.nixlore.dev>
References: <347881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347881/commits/233d422887dd66530e2b6234f1ee39f0aec79ee1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 859da5be81dd..aaff9221d5f0 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -57,6 +57,7 @@ in {
       example = "/run/secrets/tailscale_key";
       description = ''
         A file containing the auth key.
+        Tailscale will be automatically started if provided.
       '';
     };
 
