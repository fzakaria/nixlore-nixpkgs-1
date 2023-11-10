From: "itstarsun" <itstarsun@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muon: add meta.mainProgram
Date: Fri, 10 Nov 2023 12:04:51 +0000
Message-ID: <266655.patch.b5e89202d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <266655@nixpkgs.nixlore.dev>
References: <266655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266655/commits/b5e89202d2fff62fcac041affde9e371bd638be1
X-GitHub-Login: itstarsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/muon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/muon/default.nix b/pkgs/development/tools/build-managers/muon/default.nix
index c3be1a4bc535..92593bb60e5f 100644
--- a/pkgs/development/tools/build-managers/muon/default.nix
+++ b/pkgs/development/tools/build-managers/muon/default.nix
@@ -130,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.unix;
     broken = stdenv.isDarwin; # typical `ar failure`
+    mainProgram = "muon";
   };
 })
 # TODO LIST:
