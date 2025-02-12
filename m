From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/66] nixos/scrutiny: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:59 +0000
Message-ID: <381524.patch.dd647a421810@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/dd647a4218108e8513721fd61555996422bd79fe
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/scrutiny.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
index 37a991674dae..3265d94f6cd3 100644
--- a/nixos/modules/services/monitoring/scrutiny.nix
+++ b/nixos/modules/services/monitoring/scrutiny.nix
@@ -35,7 +35,7 @@ in
         description = ''
           Scrutiny settings to be rendered into the configuration file.
 
-          See https://github.com/AnalogJ/scrutiny/blob/master/example.scrutiny.yaml.
+          See <https://github.com/AnalogJ/scrutiny/blob/master/example.scrutiny.yaml>.
         '';
         default = { };
         type = submodule {
@@ -129,7 +129,7 @@ in
           description = ''
             Collector settings to be rendered into the collector configuration file.
 
-            See https://github.com/AnalogJ/scrutiny/blob/master/example.collector.yaml.
+            See <https://github.com/AnalogJ/scrutiny/blob/master/example.collector.yaml>.
           '';
           default = { };
           type = submodule {
