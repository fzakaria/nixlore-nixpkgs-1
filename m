From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgeotag: 1.7.0 -> 1.8.0
Date: Tue, 01 Apr 2025 09:46:26 +0000
Message-ID: <395131.patch.be2fa6a4a04c@nixpkgs.nixlore.dev>
In-Reply-To: <395131@nixpkgs.nixlore.dev>
References: <395131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395131/commits/be2fa6a4a04cc0b13e4764172af34db8e2a43fc6
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kg/kgeotag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
index ab6174f8dd43..d1c98e27a163 100644
--- a/pkgs/by-name/kg/kgeotag/package.nix
+++ b/pkgs/by-name/kg/kgeotag/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation rec {
   pname = "kgeotag";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "kgeotag";
     owner = "graphics";
     rev = "v${version}";
-    hash = "sha256-/NYAR/18Dh+fphCBz/zFWj/xqEl28e77ZtV8LlcGyMI=";
+    hash = "sha256-3PEtwTGvyH5RFBWQ9LI7FNlet46JYiVp9w5VtVvB454=";
   };
 
   nativeBuildInputs = [
