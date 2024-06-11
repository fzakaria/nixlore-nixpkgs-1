From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bump hung ofborg run
Date: Tue, 11 Jun 2024 23:01:07 +0000
Message-ID: <319157.patch.2bb41346a899@nixpkgs.nixlore.dev>
In-Reply-To: <319157@nixpkgs.nixlore.dev>
References: <319157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319157/commits/2bb41346a8990c866c2fa9f377fadc59c82a3001
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-recorder/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tr/trunk-recorder/package.nix b/pkgs/by-name/tr/trunk-recorder/package.nix
index d9d871fb51e3..6b28c992ed49 100644
--- a/pkgs/by-name/tr/trunk-recorder/package.nix
+++ b/pkgs/by-name/tr/trunk-recorder/package.nix
@@ -31,7 +31,6 @@
 , sox
 , fdk-aac-encoder
 }:
-
 stdenv.mkDerivation rec {
   pname = "trunk-recorder";
   version = "4.7.1";
