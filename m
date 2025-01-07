From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gama-tui: 1.1.4 -> 1.2.0
Date: Tue, 07 Jan 2025 01:28:44 +0000
Message-ID: <371636.patch.3387ac7d1795@nixpkgs.nixlore.dev>
In-Reply-To: <371636@nixpkgs.nixlore.dev>
References: <371636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371636/commits/3387ac7d1795490631be55fde128c0b80590bf15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gama-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gama-tui/package.nix b/pkgs/by-name/ga/gama-tui/package.nix
index b1a7168ceff7..92c0ce09a019 100644
--- a/pkgs/by-name/ga/gama-tui/package.nix
+++ b/pkgs/by-name/ga/gama-tui/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "gama-tui";
-  version = "1.1.4";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "termkit";
     repo = "gama";
     tag = "v${version}";
-    hash = "sha256-laE3lW2MX3vYxsF5iHl0sLKCAPRAIZGQs72+vdbX4t0=";
+    hash = "sha256-ZMM+Nt/9Bqmx7kzlhZM8I++BYZhwilRjNXSTAmOrxk4=";
   };
 
-  vendorHash = "sha256-rx18df0iiYqQToydXcA6Kqsn3lePIL1RNMSvD+a4WrI=";
+  vendorHash = "sha256-PTyrSXLMr244+ZTvjBBUc1gmwYXBAs0bXZS2t3aSWFQ=";
 
   ldflags = [
     "-s"
