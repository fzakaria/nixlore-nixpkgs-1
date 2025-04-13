From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.toggle-pane: 25.2.26-unstable-2025-03-02 -> 25.2.26-unstable-2025-03-19
Date: Sun, 13 Apr 2025 12:47:53 +0000
Message-ID: <398348.patch.f4cf12560969@nixpkgs.nixlore.dev>
In-Reply-To: <398348@nixpkgs.nixlore.dev>
References: <398348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398348/commits/f4cf1256096908ab96d28010deaa3eb9b733a8af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/toggle-pane/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/toggle-pane/default.nix b/pkgs/by-name/ya/yazi/plugins/toggle-pane/default.nix
index a77ea05970eb..5a1cefc8fda9 100644
--- a/pkgs/by-name/ya/yazi/plugins/toggle-pane/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/toggle-pane/default.nix
@@ -5,7 +5,7 @@
 }:
 mkYaziPlugin {
   pname = "toggle-pane.yazi";
-  version = "25.2.26-unstable-2025-03-02";
+  version = "25.2.26-unstable-2025-03-19";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
