From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] armagetronad: 0.2.9.1.1 -> 0.2.9.2.3
Date: Sun, 28 Jan 2024 22:37:11 +0000
Message-ID: <284626.patch.24c913ddeb1a@nixpkgs.nixlore.dev>
In-Reply-To: <284626@nixpkgs.nixlore.dev>
References: <284626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284626/commits/24c913ddeb1a6d294448b06f2dcafd155f316dd9
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/armagetronad/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index c58bea2dd343..91e2fd024535 100644
--- a/pkgs/games/armagetronad/default.nix
+++ b/pkgs/games/armagetronad/default.nix
@@ -41,9 +41,9 @@ let
     # https://gitlab.com/armagetronad/armagetronad/-/tags
     ${latestVersionMajor} =
       let
-        version = "${latestVersionMajor}.1.1";
+        version = "${latestVersionMajor}.2.3";
         rev = "v${version}";
-        hash = "sha256-tvmKGqzH8IYTSeahc8XmN3RV+GdE5GsP8pAlwG8Ph3M=";
+        hash = "sha256-lfYJ3luGK9hB0aiiBiJIqq5ddANqGaVtKXckbo4fl2g=";
       in dedicatedServer: {
         inherit version;
         src = fetchArmagetron rev hash;
@@ -183,7 +183,6 @@ let
         inherit mainProgram;
         homepage = "https://www.armagetronad.org";
         description = "A multiplayer networked arcade racing game in 3D similar to Tron";
-        mainProgram = "armagetronad-dedicated";
         maintainers = with maintainers; [ numinit ];
         license = licenses.gpl2Plus;
         platforms = platforms.linux;
