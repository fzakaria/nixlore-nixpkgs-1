From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] blackbox: add homepage
Date: Sat, 22 Mar 2025 13:09:00 +0000
Message-ID: <392090.patch.8d5548bba35e@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/8d5548bba35ec4023cab0f159a7575037ee19cdc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/blackbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/blackbox/default.nix b/pkgs/applications/version-management/blackbox/default.nix
index 70c0bd6e3597..80f4858aa5f4 100644
--- a/pkgs/applications/version-management/blackbox/default.nix
+++ b/pkgs/applications/version-management/blackbox/default.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Safely store secrets in a VCS repo";
+    homepage = "https://github.com/StackExchange/blackbox";
     maintainers = with maintainers; [ ericsagnes ];
     license = licenses.mit;
     platforms = platforms.all;
