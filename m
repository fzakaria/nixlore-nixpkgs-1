From: "Oliver Wilkins" <okwilkins@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-sessionx: 508359b8a6e2e242a9270292160624406be3bbca -> 42c18389e73b80381d054dd1005b8c9a66942248
Date: Tue, 10 Jun 2025 17:54:05 +0000
Message-ID: <415643.patch.aba8e578b09c@nixpkgs.nixlore.dev>
In-Reply-To: <415643@nixpkgs.nixlore.dev>
References: <415643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415643/commits/aba8e578b09cee44661d5ab65ea3d4570bb2955b
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8cc8f8200cd5..b8b643066514 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -870,12 +870,12 @@ in
 
   tmux-sessionx = mkTmuxPlugin {
     pluginName = "sessionx";
-    version = "0-unstable-2024-09-22";
+    version = "0-unstable-2025-01-07";
     src = fetchFromGitHub {
       owner = "omerxx";
       repo = "tmux-sessionx";
-      rev = "508359b8a6e2e242a9270292160624406be3bbca";
-      hash = "sha256-nbzn3qxMGRzxFnLBVrjqGl09++9YOK4QrLoYiHUS9jY=";
+      rev = "42c18389e73b80381d054dd1005b8c9a66942248";
+      hash = "sha256-SRKI4mliMSMp/Yd+oSn48ArbbRA+szaj70BQeTd8NhM=";
     };
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postPatch = ''
