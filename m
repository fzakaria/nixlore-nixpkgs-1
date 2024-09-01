From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-openldap-exporter: 2.2.2 -> 2.3.2
Date: Sun, 01 Sep 2024 01:40:07 +0000
Message-ID: <338712.patch.a67c622c5158@nixpkgs.nixlore.dev>
In-Reply-To: <338712@nixpkgs.nixlore.dev>
References: <338712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338712/commits/a67c622c515831673bbd06ca61c58109e3f2c836
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/openldap-exporter.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/openldap-exporter.nix b/pkgs/servers/monitoring/prometheus/openldap-exporter.nix
index 49181699d65a..162aa1d95ac7 100644
--- a/pkgs/servers/monitoring/prometheus/openldap-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/openldap-exporter.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "openldap_exporter";
-  version = "2.2.2";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "tomcz";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-1u+89odwV/lz34wtrK91lET2bOqkH6kRA7JCjzsmiEg=";
+    sha256 = "sha256-Z7Num+vdTdxybN42119WAoWQYntQFNyR/SgBChpqZMk=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-t119+SL8urK0mdTg6zYh1DigxpEVlpsEsza83XyrhMU=";
 
   ldflags = [
     "-s"
