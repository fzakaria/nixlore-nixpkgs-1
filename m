From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] x16.run: set pname and version
Date: Mon, 02 Dec 2024 23:20:25 +0000
Message-ID: <361250.patch.d8af5c5da225@nixpkgs.nixlore.dev>
In-Reply-To: <361250@nixpkgs.nixlore.dev>
References: <361250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361250/commits/d8af5c5da2251f29724fcfc49082a033d85777a4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x16/run.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/x1/x16/run.nix b/pkgs/by-name/x1/x16/run.nix
index 274e98afecca..a9f72da4d32c 100644
--- a/pkgs/by-name/x1/x16/run.nix
+++ b/pkgs/by-name/x1/x16/run.nix
@@ -22,7 +22,8 @@ let
   };
 in
 symlinkJoin {
-  name = "run-x16-${emulator.version}";
+  pname = "run-x16";
+  inherit (emulator) version;
 
   paths = [
     emulator
