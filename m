From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix hashes
Date: Tue, 08 Jul 2025 14:19:54 +0000
Message-ID: <423496.patch.1df8245c2a52@nixpkgs.nixlore.dev>
In-Reply-To: <423496@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496/commits/1df8245c2a522a980ab0819d114ce65729ecc0ed
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix                  | 2 +-
 pkgs/development/ocaml-modules/smtml/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 89d4043abada..18ce88812f6e 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -21,7 +21,7 @@ ocamlPackages.buildDunePackage rec {
     repo = "owi";
     rev = "bcd7d362ed165c542deb2d49da1d45296aa03277";
     fetchSubmodules = true;
-    hash = "sha256-ewaAkSyxtiiE8WcHusOyZDesqI61kCEN3pMb99R7Dkw=";
+    hash = "sha256-611k9CQx0C3QKR4NZpnr77LoBZSFBEdU0uRnZshO1cc=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index 0669c114e7d2..dd3999f3f960 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -31,7 +31,7 @@ buildDunePackage rec {
     owner = "formalsec";
     repo = "smtml";
     tag = "v${version}";
-    hash = "sha256-QxVORnu28mcs54ZEPMxI5Bch/+/gkIfn0bTqrnSKUOw=";
+    hash = "sha256-gmYyVUkwXBqGKGhp6Pqdf2PJafUJ1hF96WxOLq1h2f8=";
   };
 
   nativeBuildInputs = [
