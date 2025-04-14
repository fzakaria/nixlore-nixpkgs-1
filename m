From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock-color: add mainProgram
Date: Mon, 14 Apr 2025 17:45:02 +0000
Message-ID: <398630.patch.6678a83cc56d@nixpkgs.nixlore.dev>
In-Reply-To: <398630@nixpkgs.nixlore.dev>
References: <398630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398630/commits/6678a83cc56dca6c435b85b463eae9d7e38c3ec9
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock-color.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
index cea706f8e84f..c9cbe06ba560 100644
--- a/pkgs/applications/window-managers/i3/lock-color.nix
+++ b/pkgs/applications/window-managers/i3/lock-color.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/PandorasFox/i3lock-color";
     maintainers = with maintainers; [ malyn ];
+    mainProgram = "i3lock-color";
     license = licenses.bsd3;
 
     platforms = platforms.all;
