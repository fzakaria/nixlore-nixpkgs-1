From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.15.1 -> 0.16.0-dev.1
Date: Sat, 19 Apr 2025 12:51:20 +0000
Message-ID: <400069.patch.ae344aafa476@nixpkgs.nixlore.dev>
In-Reply-To: <400069@nixpkgs.nixlore.dev>
References: <400069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400069/commits/ae344aafa476d2fee36560d0725b4aa4ac39e186
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 99978a95e8bc..c5f37b346124 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,7 +1,7 @@
 rec {
-  version = "0.15.1";
+  version = "0.16.0-dev.1";
   tag = version;
-  hash = "sha256-PTpGjJCTqc8bgCfKoq8Bh5eb5vWc1ZjWtdZXMY2j2f8=";
-  cargoHash = "sha256-UAwlnJsZfHnKzchhn79cBsX3iRPV+N52szRMiv2NBno=";
+  hash = "sha256-fW8ntGSK6MX6shXqnKxLD52vDovFol+/tZtr0Hw5Btc=";
+  cargoHash = "sha256-1pcDM7VUVqigBeJ+loEUEOOPlggOsYir/Dge663UtSQ=";
   updateScript = ./update-unstable.sh;
 }
