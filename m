From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] tmuxPlugins.open: unstable-2019-12-02 -> 3.0.0-unstable-2022-08-22
Date: Fri, 08 Dec 2023 17:20:15 +0000
Message-ID: <272954.patch.ccd03fccd73c@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/ccd03fccd73c2dd174d19a45858f3ba7167d3b43
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 826a0123043b..f46506415943 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -425,12 +425,12 @@ in rec {
 
   open = mkTmuxPlugin {
     pluginName = "open";
-    version = "unstable-2019-12-02";
+    version = "3.0.0-unstable-2022-08-22";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-open";
-      rev = "cedb4584908bd8458fadc8d3e64101d3cbb48d46";
-      sha256 = "10s0xdhmg0dhpj13ybcq72pw3xgb2dq5v5h2mwidzqyh9g17wndh";
+      rev = "763d0a852e6703ce0f5090a508330012a7e6788e";
+      hash = "sha256-Thii7D21MKodtjn/MzMjOGbJX8BwnS+fQqAtYv8CjPc=";
     };
   };
 
