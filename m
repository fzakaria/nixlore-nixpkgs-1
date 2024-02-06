From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonic-pi: bump elixir
Date: Tue, 06 Feb 2024 00:54:55 +0000
Message-ID: <286600.patch.30332b97c376@nixpkgs.nixlore.dev>
In-Reply-To: <286600@nixpkgs.nixlore.dev>
References: <286600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286600/commits/30332b97c376ee71c3a7bbf2b489954a252bbc7f
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 441a1439b1c1..1020e0502754 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35185,10 +35185,7 @@ with pkgs;
 
   wavebox = libsForQt5.callPackage ../applications/networking/instant-messengers/wavebox { };
 
-  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi {
-    elixir = elixir_1_14;
-    beamPackages = beamPackages.extend (self: super: { elixir = elixir_1_14; });
-  };
+  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
 
   stag = callPackage ../applications/misc/stag {
     curses = ncurses;
