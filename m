From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/66] nixos/tempo: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:14 +0000
Message-ID: <381524.patch.2dc075ab89b7@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/2dc075ab89b779957d20328ae1c01ea24f3f96f7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/tracing/tempo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
index 5d329cc7f530..d5a5568d8f33 100644
--- a/nixos/modules/services/tracing/tempo.nix
+++ b/nixos/modules/services/tracing/tempo.nix
@@ -27,7 +27,7 @@ in
       description = ''
         Specify the configuration for Tempo in Nix.
 
-        See https://grafana.com/docs/tempo/latest/configuration/ for available options.
+        See <https://grafana.com/docs/tempo/latest/configuration/> for available options.
       '';
     };
 
