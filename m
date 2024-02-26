From: "John Pertoft" <john.pertoft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ms-vscode-remote.remote-containers: 0.305.0 -> 0.347.0
Date: Mon, 26 Feb 2024 21:49:03 +0000
Message-ID: <291676.patch.c3bc720fb7c7@nixpkgs.nixlore.dev>
In-Reply-To: <291676@nixpkgs.nixlore.dev>
References: <291676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291676/commits/c3bc720fb7c7246daca4afaee3b160dc2ee03d63
X-GitHub-Login: johnPertoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 678bd8ea4df9..dac298ef6a99 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2913,8 +2913,8 @@ let
         mktplcRef = {
           name = "remote-containers";
           publisher = "ms-vscode-remote";
-          version = "0.305.0";
-          sha256 = "sha256-srSRD/wgDbQo9P1uJk8YtcXPZO62keG5kRnp1TmHqOc=";
+          version = "0.347.0";
+          sha256 = "sha256-E9H1nPWG5JuzBxbYc/yWd8Y3azEWrd9whGirl0GK7kU=";
         };
         meta = {
           description = "Open any folder or repository inside a Docker container.";
