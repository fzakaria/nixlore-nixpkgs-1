From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: include `pulseaudio` in fhs
Date: Mon, 06 May 2024 07:36:58 +0000
Message-ID: <309485.patch.5428b80fa138@nixpkgs.nixlore.dev>
In-Reply-To: <309485@nixpkgs.nixlore.dev>
References: <309485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309485/commits/5428b80fa1380c17029e1221891cfa23f3c3f79f
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index bb631909872c..72d03e840595 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -184,6 +184,7 @@ buildFHSEnv {
 
   targetPkgs = pkgs: with pkgs; [
     alsa-lib
+    pulseaudio
     aprutil
     bzip2
     davinci
