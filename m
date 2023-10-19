From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oversteer: add changelog to meta
Date: Thu, 19 Oct 2023 10:42:43 +0000
Message-ID: <262029.patch.d65e6602222c@nixpkgs.nixlore.dev>
In-Reply-To: <262029@nixpkgs.nixlore.dev>
References: <262029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262029/commits/d65e6602222c974264fc944916035fc2aee22157
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oversteer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/oversteer/default.nix b/pkgs/applications/misc/oversteer/default.nix
index 7f7cf60836d1..54c042c2c46a 100644
--- a/pkgs/applications/misc/oversteer/default.nix
+++ b/pkgs/applications/misc/oversteer/default.nix
@@ -68,6 +68,7 @@ in stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://github.com/berarma/oversteer";
+    changelog = "https://github.com/berarma/oversteer/releases/tag/${version}";
     description = "Steering Wheel Manager for Linux";
     license = licenses.gpl3;
     maintainers = [ maintainers.srounce ];
