From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2025-06-28 -> 0-unstable-2025-07-08
Date: Tue, 08 Jul 2025 15:29:46 +0000
Message-ID: <423512.patch.aa139f0e2399@nixpkgs.nixlore.dev>
In-Reply-To: <423512@nixpkgs.nixlore.dev>
References: <423512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423512/commits/aa139f0e239922c7f6d2d8b88f18168fb3bf98c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 035bf1c2a8ca..ea1af5f85b13 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -38,14 +38,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2025-06-28";
+    version = "0-unstable-2025-07-08";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "df76647c52b56101f152c5dec7c1d08f1732ceb7";
-      hash = "sha256-8Rh42DFLyQz+4cWA8x5wpFO41DusMuTo8NAloprw5w0=";
+      rev = "bd593d0bad2189f57657bbcfa2c5e86f795c680e";
+      hash = "sha256-vNI66OKA8LPXqc2mt8lm4iKS6njRLQhjzcykCQyPJsk=";
     };
 
     postPatch = ''
