From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update `license` and `platforms`
Date: Sat, 19 Oct 2024 02:14:06 +0000
Message-ID: <349674.patch.af6756b02777@nixpkgs.nixlore.dev>
In-Reply-To: <349674@nixpkgs.nixlore.dev>
References: <349674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349674/commits/af6756b02777d8d4ac3b8ff690cfaf5ab6445a7e
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/host-spawn/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/host-spawn/package.nix b/pkgs/by-name/ho/host-spawn/package.nix
index a2589f84a422..6fd12d0968e6 100644
--- a/pkgs/by-name/ho/host-spawn/package.nix
+++ b/pkgs/by-name/ho/host-spawn/package.nix
@@ -20,7 +20,8 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://github.com/1player/host-spawn";
     description = "Run commands on your host machine from inside your flatpak sandbox, toolbox or distrobox containers";
-    license = licenses.mit;
+    license = licenses.mit0;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ garrison ];
     mainProgram = "host-spawn";
   };
