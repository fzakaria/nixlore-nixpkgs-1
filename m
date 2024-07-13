From: "Marek Maksimczyk" <marek.maksimczyk@mandos.net.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.session-wizard: 1.3.1 -> 1.4.0
Date: Sat, 13 Jul 2024 08:12:22 +0000
Message-ID: <326758.patch.98d84f2a65d7@nixpkgs.nixlore.dev>
In-Reply-To: <326758@nixpkgs.nixlore.dev>
References: <326758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326758/commits/98d84f2a65d7529c9ef4f144ae44898f0a07c302
X-GitHub-Login: mandos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 76b786001d80..97f02464b044 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -587,7 +587,7 @@ in rec {
   session-wizard = mkTmuxPlugin rec {
     pluginName = "session-wizard";
     rtpFilePath = "session-wizard.tmux";
-    version = "1.3.1";
+    version = "1.4.0";
     src = pkgs.fetchFromGitHub {
       owner = "27medkamal";
       repo = "tmux-session-wizard";
@@ -603,6 +603,7 @@ in rec {
         * Naming a session after a folder/project
         * Switching sessions
         * Viewing current or creating new sessions in one popup
+        * Switching windows
       '';
       license = licenses.mit;
       platforms = platforms.unix;
