From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prometheus-sabnzbd-exporter: 0.1.73 -> 0.1.78
Date: Fri, 22 Nov 2024 16:53:56 +0000
Message-ID: <358191.patch.0b8c0c5467b4@nixpkgs.nixlore.dev>
In-Reply-To: <358191@nixpkgs.nixlore.dev>
References: <358191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358191/commits/0b8c0c5467b42228a61bd34fd55a28faa42f75cd
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
index ab7e23ccc4c4..76c6ed0d0efd 100644
--- a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sabnzbd_exporter";
-  version = "0.1.73";
+  version = "0.1.78";
 
   format = "other";
 
@@ -10,7 +10,7 @@ python3Packages.buildPythonApplication rec {
     owner = "msroest";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-c+NbaHYr/CzZ94/i92W2g7+RBSPSmkE2yszNE6L6M6Y=";
+    hash = "sha256-BLqG2I7D/bqRj6+/LUKOimmTRTH/kRdukkGdOJT3+PA=";
   };
 
   propagatedBuildInputs = with python3Packages; [ prometheus-client requests ];
