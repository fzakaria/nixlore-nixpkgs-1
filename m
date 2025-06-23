From: "Mitchell Hanberg" <mitch@mitchellhanberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: 1.36.3.5071 -> 1.37.0.5076
Date: Mon, 23 Jun 2025 00:50:09 +0000
Message-ID: <419134.patch.582e22f0e767@nixpkgs.nixlore.dev>
In-Reply-To: <419134@nixpkgs.nixlore.dev>
References: <419134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419134/commits/582e22f0e767ed14d95af026a0cb3ae377a0d2b2
X-GitHub-Login: mhanberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prowlarr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index 1f8fa5a9a97c..0fe5714ff861 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -37,16 +37,16 @@ let
 
   hash =
     {
-      aarch64-darwin = "sha256-IkFkQoEPVaV+eVp2DkZECXTkzJyyNYTUBsCBdXCBZC8=";
-      aarch64-linux = "sha256-uwg5Ec9MC6jLwNdauF1tj2gSkhWdyhvWnUTLt8P1OZw=";
-      x86_64-darwin = "sha256-mdDZvKyhKXnHEKvZRH8Di6dZP80AEktnkMOnIZW+Gik=";
-      x86_64-linux = "sha256-N0KDb6MsGAJKSh5GSm7aiamjflHRXb06fL1KM2T1+bg=";
+      aarch64-darwin = "sha256-5xWHi/QFlqwAhuQHqZjGr7QJrzRW3cKlvaxkSscf1fw=";
+      aarch64-linux = "sha256-uf4DmzjvqJSqjusVMg3hlaH+NfYRNLDKBPLX75ycojQ=";
+      x86_64-darwin = "sha256-c01QkwezRJNRYACoEoQ1AUhvhOeFIsIAU10h6SbSl6M=";
+      x86_64-linux = "sha256-+ejQ9wP8OijUQBZ8oJd1VUJicO+kb49QxaWmo2QbDZg=";
     }
     .${stdenv.hostPlatform.system} or unsupported;
 in
 stdenv.mkDerivation rec {
   inherit pname;
-  version = "1.36.3.5071";
+  version = "1.37.0.5076";
 
   src = fetchurl {
     url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.master.${version}.${os}-core-${arch}.tar.gz";
