From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] botan3: add modern policy
Date: Sun, 18 May 2025 13:38:47 +0000
Message-ID: <408391.patch.f44dc952969f@nixpkgs.nixlore.dev>
In-Reply-To: <408391@nixpkgs.nixlore.dev>
References: <408391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408391/commits/f44dc952969f80b17e59360b4270cd18da064170
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index f64656f79876..df4ae1ba0637 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -27,6 +27,8 @@ assert lib.assertOneOf "policy" policy [
   "bsi"
   # only allow NIST approved algorithms in FIPS 140
   "fips140"
+  # only allow "modern" algorithms
+  "modern"
 ];
 
 let
