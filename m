From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/opentelemetry-collector: formatting
Date: Fri, 04 Apr 2025 04:25:58 +0000
Message-ID: <395925.patch.015b25f6b8e1@nixpkgs.nixlore.dev>
In-Reply-To: <395925@nixpkgs.nixlore.dev>
References: <395925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395925/commits/015b25f6b8e1b444c41018f18ff848287e134f5e
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/opentelemetry-collector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index d0ebd3dae09c..108465741bbf 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -68,7 +68,7 @@ in
             else
               cfg.configFile;
         in
-          "${getExe opentelemetry-collector} --config=file:${conf} $1";
+        "${getExe opentelemetry-collector} --config=file:${conf} $1";
 
       serviceConfig = {
         DynamicUser = true;
