From: "Mikkel Jeppesen" <2756925+Duckle29@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixed hash
Date: Sat, 21 Sep 2024 19:02:10 +0000
Message-ID: <343550.patch.beeae88591c0@nixpkgs.nixlore.dev>
In-Reply-To: <343550@nixpkgs.nixlore.dev>
References: <343550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343550/commits/beeae88591c02a9bc8d3ff8c2188230f8b180b05
X-GitHub-Login: Duckle29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/thelounge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
index 7462ff8b8d87..e82457b29166 100644
--- a/pkgs/applications/networking/irc/thelounge/default.nix
+++ b/pkgs/applications/networking/irc/thelounge/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "thelounge";
     repo = "thelounge";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-csVrgsEy9HjSBXxtgNG0hcBrR9COlcadhMQrw6BWPc4=";
+    hash = "sha256-lDbyqVFjhF2etRx31ax7KiQ1QKgVhD8xkTog/E3pUlA=";
   };
 
   # Allow setting package path for the NixOS module.
