From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomerium: 0.29.3 -> 0.29.4
Date: Fri, 30 May 2025 01:28:35 +0000
Message-ID: <412219.patch.357da45f9922@nixpkgs.nixlore.dev>
In-Reply-To: <412219@nixpkgs.nixlore.dev>
References: <412219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412219/commits/357da45f9922ae9e8ca45eeeb051c50628ea4fd9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76c603b4156960cf3bc35cfc0ea9038d93c735ce)
---
 pkgs/by-name/po/pomerium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 0c76b846b00a..426de7ce19f9 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -19,12 +19,12 @@ let
 in
 buildGo123Module rec {
   pname = "pomerium";
-  version = "0.29.3";
+  version = "0.29.4";
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "pomerium";
     rev = "v${version}";
-    hash = "sha256-jlNU6pygq6X0DL3f25aVGHB8VoKw+VEdNFB5QY8MR9E=";
+    hash = "sha256-Oj/wC3rr7CAw2iB0H8yUvzv5VCEIo8kc5sZrxFX6NrI=";
   };
 
   vendorHash = "sha256-K9LcGvANajoVKEDIswahD0mT5845qGZzafmWMKkVn8Q=";
