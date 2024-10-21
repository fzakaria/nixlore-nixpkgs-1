From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: document tailscale-autoconnect
Date: Mon, 21 Oct 2024 04:33:30 +0000
Message-ID: <350140.patch.6497e4e4b3a8@nixpkgs.nixlore.dev>
In-Reply-To: <350140@nixpkgs.nixlore.dev>
References: <350140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350140/commits/6497e4e4b3a8a459a280db8b13a6d75dd02914ef
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 233d422887dd66530e2b6234f1ee39f0aec79ee1)
---
 nixos/modules/services/networking/tailscale.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 1b017dc30a2a..6bbdf418464e 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -57,6 +57,7 @@ in {
       example = "/run/secrets/tailscale_key";
       description = ''
         A file containing the auth key.
+        Tailscale will be automatically started if provided.
       '';
     };
 
