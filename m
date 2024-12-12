From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-container: 0.12 -> 0.13
Date: Thu, 12 Dec 2024 12:15:51 +0000
Message-ID: <364574.patch.39ab44a5666c@nixpkgs.nixlore.dev>
In-Reply-To: <364574@nixpkgs.nixlore.dev>
References: <364574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364574/commits/39ab44a5666c67b06e9f42802cda6bc80dc77f51
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extra-container/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index 84a5367b449a..f4298130399f 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "extra-container";
-  version = "0.12";
+  version = "0.13";
 
   src = fetchFromGitHub {
     owner = "erikarvstedt";
     repo = pname;
     rev = version;
-    hash = "sha256-/5wPv962ZHvZoZMOr4nMz7qcvbzlExRYS2nrnay/PU8=";
+    hash = "sha256-vgh3TqfkFdnPxREBedw4MQehIDc3N8YyxBOB45n+AvU=";
   };
 
   buildCommand = ''
