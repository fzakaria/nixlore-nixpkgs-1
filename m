From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/66] nixos/opentelemetry-collector: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:57 +0000
Message-ID: <381524.patch.8cb56e948fd3@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/8cb56e948fd333654e84e236fa45c970e0ec9588
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/opentelemetry-collector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index 55502a77366b..125dec00b6cf 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -32,7 +32,7 @@ in
       description = ''
         Specify the configuration for Opentelemetry Collector in Nix.
 
-        See https://opentelemetry.io/docs/collector/configuration/ for available options.
+        See <https://opentelemetry.io/docs/collector/configuration/> for available options.
       '';
     };
 
