From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] webtorrent_desktop: source hash
Date: Sun, 16 Jun 2024 15:31:35 +0000
Message-ID: <320293.patch.f662dae04d44@nixpkgs.nixlore.dev>
In-Reply-To: <320293@nixpkgs.nixlore.dev>
References: <320293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320293/commits/f662dae04d44758f5078c8c4c731f6b5804cb275
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/webtorrent_desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/webtorrent_desktop/default.nix b/pkgs/applications/video/webtorrent_desktop/default.nix
index a21ddce13873..cfd818a89662 100644
--- a/pkgs/applications/video/webtorrent_desktop/default.nix
+++ b/pkgs/applications/video/webtorrent_desktop/default.nix
@@ -7,7 +7,7 @@ buildNpmPackage {
     owner = "webtorrent";
     repo = "webtorrent-desktop";
     rev = "ac7f16e71c96c5ad670bfcb8728df5af78ae21a1";
-    sha256 = "";
+    sha256 = "sha256-UEN5NhLVSQEO8rsiTW1hJPjNFL9KobW/Bho98FzKaf4=";
   };
   patches = [
     # startup fix
