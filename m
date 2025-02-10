From: "Adminy" <22717869+adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colloid-icon-theme: 2024-10-18 -> 2025-02-09
Date: Mon, 10 Feb 2025 13:16:32 +0000
Message-ID: <380895.patch.b6e7bcd8ceb8@nixpkgs.nixlore.dev>
In-Reply-To: <380895@nixpkgs.nixlore.dev>
References: <380895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380895/commits/b6e7bcd8ceb8220a7b5e36ec7af58db8ed1bc7b6
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colloid-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/colloid-icon-theme/package.nix b/pkgs/by-name/co/colloid-icon-theme/package.nix
index 3b2ea4b9987a..03b93d6848cd 100644
--- a/pkgs/by-name/co/colloid-icon-theme/package.nix
+++ b/pkgs/by-name/co/colloid-icon-theme/package.nix
@@ -44,13 +44,13 @@ lib.checkListOfEnum "${pname}: scheme variants"
   stdenvNoCC.mkDerivation
   rec {
     inherit pname;
-    version = "2024-10-18";
+    version = "2025-02-09";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = pname;
       rev = version;
-      hash = "sha256-xpRgOt/FqZSbtOlZKlZS1ILQn6OAwqKAXX3hj41Wo+0=";
+      hash = "sha256-x2SSaIkKm1415avO7R6TPkpghM30HmMdjMFUUyPWZsk=";
     };
 
     nativeBuildInputs = [
