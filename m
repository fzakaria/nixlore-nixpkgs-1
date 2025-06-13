From: "ProggerX" <x@proggers.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tshock: 5.2.3 -> 5.2.4
Date: Fri, 13 Jun 2025 14:19:52 +0000
Message-ID: <416460.patch.aeeb08a4916b@nixpkgs.nixlore.dev>
In-Reply-To: <416460@nixpkgs.nixlore.dev>
References: <416460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416460/commits/aeeb08a4916b84f1ed702a80d78853c69ec5e596
X-GitHub-Login: ProggerX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tshock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tshock/package.nix b/pkgs/by-name/ts/tshock/package.nix
index 5e4379c8d954..339c323dbe82 100644
--- a/pkgs/by-name/ts/tshock/package.nix
+++ b/pkgs/by-name/ts/tshock/package.nix
@@ -7,13 +7,13 @@
 }:
 buildDotnetModule rec {
   pname = "tshock";
-  version = "5.2.3";
+  version = "5.2.4";
 
   src = fetchFromGitHub {
     owner = "Pryaxis";
     repo = "TShock";
     rev = "v${version}";
-    sha256 = "sha256-1EtHpBZ7bbwVbl+tMfwpjgPuxu98XKvxlZ2+SbUlWV4=";
+    sha256 = "sha256-dQ4yux5k4K1t6ah9r4X6d1KPAMqzzCsGvBKhm0TYIjA=";
     fetchSubmodules = true;
   };
 
