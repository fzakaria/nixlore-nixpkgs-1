From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mailspring: 1.12.0 -> 1.13.1
Date: Sun, 26 Nov 2023 13:14:23 +0000
Message-ID: <270136.patch.409c5ba937c5@nixpkgs.nixlore.dev>
In-Reply-To: <270136@nixpkgs.nixlore.dev>
References: <270136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270136/commits/409c5ba937c54fd8d26905df5d2686017d09a6f8
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailspring/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
index 702e92c04c32..ba466ca3b93e 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mailspring";
-  version = "1.12.0";
+  version = "1.13.1";
 
   src = fetchurl {
     url = "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
-    hash = "sha256-6dTAPetJgYrvIEtu+2QxcBOeYFZfN/dFhM0CZFzcC/E=";
+    hash = "sha256-6brbPybpM+KVJidw6HplVqFDLrMMw7/uJ/KCZmjZBQQ=";
   };
 
   nativeBuildInputs = [
