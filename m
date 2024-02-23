From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cavalier: Updated meta URL
Date: Fri, 23 Feb 2024 04:26:42 +0000
Message-ID: <290756.patch.06fdf596b096@nixpkgs.nixlore.dev>
In-Reply-To: <290756@nixpkgs.nixlore.dev>
References: <290756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290756/commits/06fdf596b09654958592e3ccf39a22673f17a4fc
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cavalier/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/cavalier/default.nix b/pkgs/applications/audio/cavalier/default.nix
index 17fdabc5bc0d..f813e99b54d3 100644
--- a/pkgs/applications/audio/cavalier/default.nix
+++ b/pkgs/applications/audio/cavalier/default.nix
@@ -60,7 +60,7 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Audio visualizer based on CAVA with customizable LibAdwaita interface";
-    homepage = "https://github.com/fsobolev/cavalier";
+    homepage = "https://github.com/NickvisionApps/Cavalier";
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ zendo ];
