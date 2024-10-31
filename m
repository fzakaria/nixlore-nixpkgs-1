From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: add knownVulnerabilities
Date: Thu, 31 Oct 2024 00:21:10 +0000
Message-ID: <352501.patch.fd9a9c498a29@nixpkgs.nixlore.dev>
In-Reply-To: <352501@nixpkgs.nixlore.dev>
References: <352501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352501/commits/fd9a9c498a292677ce3a28c4d37f76ad6e49594e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/networking/p2p/qbittorrent/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index 07c4ca3392f9..a8dbaedef058 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -96,5 +96,8 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ Anton-Latukha kashw2 ];
+    knownVulnerabilities = [
+      "Potential Remote Code Execution https://www.openwall.com/lists/oss-security/2024/10/30/4"
+    ];
   };
 }
