From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shairport-sync: add meta.mainProgram
Date: Sat, 04 Nov 2023 16:35:14 +0000
Message-ID: <265485.patch.328cc41bf27f@nixpkgs.nixlore.dev>
In-Reply-To: <265485@nixpkgs.nixlore.dev>
References: <265485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265485/commits/328cc41bf27f2992fc1ee5f85d4ff57b8aa669e2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/shairport-sync/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index 45520841b3a1..7e034c17f55e 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/mikebrady/shairport-sync";
     description = "Airtunes server and emulator with multi-room capabilities";
     license = lib.licenses.mit;
+    mainProgram = "shairport-sync";
     maintainers = with lib.maintainers; [ lnl7 jordanisaacs ];
     platforms = lib.platforms.unix;
   };
