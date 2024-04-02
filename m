From: "Charlie Kenney" <ckenney@equinix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kns: allow building on any unix platform
Date: Tue, 02 Apr 2024 22:25:19 +0000
Message-ID: <301071.patch.ab59037ef447@nixpkgs.nixlore.dev>
In-Reply-To: <301071@nixpkgs.nixlore.dev>
References: <301071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301071/commits/ab59037ef4470934205ab968847de2f91a8dc22b
X-GitHub-Login: 0xch4z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is fine to build on both Linux and macOS at the least.
---
 pkgs/applications/networking/cluster/kns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index 522209d59183..d79eeef26692 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/blendle/kns";
     license = licenses.isc;
     maintainers = with maintainers; [ mmlb ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
