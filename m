From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neomutt: 20231221 -> 20240201
Date: Thu, 01 Feb 2024 16:47:27 +0000
Message-ID: <285578.patch.faadee07b654@nixpkgs.nixlore.dev>
In-Reply-To: <285578@nixpkgs.nixlore.dev>
References: <285578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285578/commits/faadee07b6549dade1c1ea8e27f5bd1fb076d7d6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/neomutt/neomutt/releases/tag/20240201
---
 pkgs/applications/networking/mailreaders/neomutt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index 6616a87ba6ef..4a944ec35b7e 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "20231221";
+  version = "20240201";
   pname = "neomutt";
 
   src = fetchFromGitHub {
     owner  = "neomutt";
     repo   = "neomutt";
     rev    = version;
-    sha256 = "sha256-IXly2N/DD2+XBXVIXJw1sE/0eJwbUaONDNRMi7n1T44=";
+    sha256 = "sha256-1yOjS2uHY66cKhUB9nwnRUpfg9VK5uWU9TcTXbX7shU=";
   };
 
   buildInputs = [
