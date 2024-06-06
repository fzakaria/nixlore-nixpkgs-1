From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] grafana-alloy: set mainProgram
Date: Thu, 06 Jun 2024 12:48:14 +0000
Message-ID: <317741.patch.c590fba57377@nixpkgs.nixlore.dev>
In-Reply-To: <317741@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741/commits/c590fba5737787bcf175745a97067aafd449a852
X-GitHub-Login: vunso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index d71ce67e9a71..6bb05dd24291 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -108,6 +108,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Open source OpenTelemetry Collector distribution with built-in Prometheus pipelines and support for metrics, logs, traces, and profiles";
+    mainProgram = "alloy";
     license = licenses.asl20;
     homepage = "https://grafana.com/oss/alloy";
     maintainers = with maintainers; [ flokli emilylange ];
