From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firebase-messaging: unbreak
Date: Wed, 07 May 2025 19:12:33 +0000
Message-ID: <405025.patch.25f122b8fdfd@nixpkgs.nixlore.dev>
In-Reply-To: <405025@nixpkgs.nixlore.dev>
References: <405025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405025/commits/25f122b8fdfddf9e2369f8f3a3c56d36b58a6e63
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firebase-messaging/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/firebase-messaging/default.nix b/pkgs/development/python-modules/firebase-messaging/default.nix
index 502dab1746b7..e0f69f7d4e68 100644
--- a/pkgs/development/python-modules/firebase-messaging/default.nix
+++ b/pkgs/development/python-modules/firebase-messaging/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "http-ece"
+    "protobuf"
   ];
 
   dependencies = [
