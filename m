From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] kminion: Removed platform restriction
Date: Mon, 10 Jun 2024 13:15:49 +0000
Message-ID: <318792.patch.1dfbaec1bafc@nixpkgs.nixlore.dev>
In-Reply-To: <318792@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792/commits/1dfbaec1bafc63c26b1cb0706c1ccc2a64cc409c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kminion/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 6e87c0cb5cdf..61b51836e4c5 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -37,7 +37,6 @@ buildGoModule {
   meta = with lib; {
     description = "Feature-rich Prometheus exporter for Apache Kafka written in Go";
     license = licenses.mit;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ cafkafk ];
     mainProgram = "kminion";
   };
