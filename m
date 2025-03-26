From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgeddon: 11.11 -> 11.41
Date: Wed, 26 Mar 2025 17:41:39 +0000
Message-ID: <393435.patch.1c5ec4812faf@nixpkgs.nixlore.dev>
In-Reply-To: <393435@nixpkgs.nixlore.dev>
References: <393435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393435/commits/1c5ec4812faf9198d03c94c138fd9caf582504d8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v1s1t0r1sh3r3/airgeddon/compare/refs/tags/v11.11...11.41

Changelog: https://github.com/v1s1t0r1sh3r3/airgeddon/blob/v11.41/CHANGELOG.md
---
 pkgs/by-name/ai/airgeddon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airgeddon/package.nix b/pkgs/by-name/ai/airgeddon/package.nix
index d64fb45373fa..3d03cd3e02c3 100644
--- a/pkgs/by-name/ai/airgeddon/package.nix
+++ b/pkgs/by-name/ai/airgeddon/package.nix
@@ -115,13 +115,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "airgeddon";
-  version = "11.11";
+  version = "11.41";
 
   src = fetchFromGitHub {
     owner = "v1s1t0r1sh3r3";
     repo = "airgeddon";
     tag = "v${version}";
-    hash = "sha256-3Rx1tMRIpSk+IEJGOs+t+kDlvGHYOx1IOSi+663uzrw=";
+    hash = "sha256-+hJqaEjEy8woJKE+HKg3utNrZmGeAdd0YWi62HPLN/I=";
   };
 
   strictDeps = true;
