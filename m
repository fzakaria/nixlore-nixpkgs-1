From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] openssl: 3.5 -> 4.1
Date: Thu, 10 Dec 2026 21:05:57 +0000
Message-ID: <600497.patch.b7e2a8d47771@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/b7e2a8d47771d098cf1d11268be6f75a045fd056
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210557.MEOfjln-a04-pT1Jiz9Rc6UZ3WrDc5SAUyeep-CywdY@z>

overview: https://github.com/openssl/openssl/blob/openssl-4.1/NEWS.md
changelog: https://github.com/openssl/openssl/blob/openssl-4.1/CHANGES.md
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff67000371b9..7cb65ed1b8b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5861,7 +5861,7 @@ with pkgs;
     libressl_4_4
     ;
 
-  openssl = openssl_3_5;
+  openssl = openssl_4_1;
 
   inherit (callPackages ../development/libraries/openssl { })
     openssl_3_5
