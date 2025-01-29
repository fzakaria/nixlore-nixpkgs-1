From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reader: 0.4.5 -> 0.4.6
Date: Wed, 29 Jan 2025 22:52:03 +0000
Message-ID: <377836.patch.a709ef56e682@nixpkgs.nixlore.dev>
In-Reply-To: <377836@nixpkgs.nixlore.dev>
References: <377836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377836/commits/a709ef56e682af4a1e03cacc882bfe23e00befd5
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reader/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 2d9d5a16a070..522b0b07d2f5 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -6,16 +6,16 @@
 let
   self = buildGoModule {
     pname = "reader";
-    version = "0.4.5";
+    version = "0.4.6";
 
     src = fetchFromGitHub {
       owner = "mrusme";
       repo = "reader";
-      rev = "v${self.version}";
-      hash = "sha256-9hZ7ZS+p6PoLKcuHS2re537wxojN2SzhOm5gBuRX9Xc=";
+      tag = "v${self.version}";
+      hash = "sha256-Z0mDRL02wZfmPRVDTDV85MqI5Ztctqen7PmOSW5Ee48=";
     };
 
-    vendorHash = "sha256-obYdifg3WrTyxgN/VtzgpL31ZOyPNtVT8UDQts0WodQ=";
+    vendorHash = "sha256-6k6Zmwdpc4rBsahtU9nJmTUqfDZi6EeaJGVeLFzbY34=";
 
     meta = {
       description = "Lightweight tool offering better readability of web pages on the CLI";
