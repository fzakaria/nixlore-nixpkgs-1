From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: define meta.mainProgram
Date: Sat, 12 Oct 2024 18:51:51 +0000
Message-ID: <348130.patch.56a27089c7d4@nixpkgs.nixlore.dev>
In-Reply-To: <348130@nixpkgs.nixlore.dev>
References: <348130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348130/commits/56a27089c7d49d3eaeab8b5d9e244727e116b362
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index b0d5ffaa17cf..c15904cbe49f 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -43,6 +43,7 @@ buildDotnetModule rec {
 
   meta = with lib; {
     description = "API Support for your favorite torrent trackers";
+    mainProgram = "jackett";
     homepage = "https://github.com/Jackett/Jackett/";
     changelog = "https://github.com/Jackett/Jackett/releases/tag/v${version}";
     license = licenses.gpl2Only;
