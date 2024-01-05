From: "RTUnreal" <22859658+RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flock: add mainProgram
Date: Fri, 05 Jan 2024 14:08:40 +0000
Message-ID: <278933.patch.7168adee043d@nixpkgs.nixlore.dev>
In-Reply-To: <278933@nixpkgs.nixlore.dev>
References: <278933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278933/commits/7168adee043daa15243eb4f2509a1617fa6891af
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flock/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/flock/default.nix b/pkgs/development/tools/flock/default.nix
index d55c964d2fc4..7b6aadc47161 100644
--- a/pkgs/development/tools/flock/default.nix
+++ b/pkgs/development/tools/flock/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Cross-platform version of flock(1)";
     maintainers = with maintainers; [ matthewbauer msfjarvis ];
+    mainProgram = "flock";
     platforms = platforms.all;
     license = licenses.isc;
   };
