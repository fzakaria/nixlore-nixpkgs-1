From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] quictls: fix openssl patch paths for 3.5
Date: Tue, 08 Apr 2025 14:56:17 +0000
Message-ID: <397123.patch.a157a39c563d@nixpkgs.nixlore.dev>
In-Reply-To: <397123@nixpkgs.nixlore.dev>
References: <397123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397123/commits/a157a39c563de4381366c0181e089bd23d35763d
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/quictls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
index a4df4553d70a..aa4baa49b866 100644
--- a/pkgs/development/libraries/quictls/default.nix
+++ b/pkgs/development/libraries/quictls/default.nix
@@ -33,9 +33,9 @@ stdenv.mkDerivation rec {
 
     (
       if stdenv.hostPlatform.isDarwin then
-        ../openssl/3.4/use-etc-ssl-certs-darwin.patch
+        ../openssl/3.5/use-etc-ssl-certs-darwin.patch
       else
-        ../openssl/3.4/use-etc-ssl-certs.patch
+        ../openssl/3.5/use-etc-ssl-certs.patch
     )
   ];
 
