From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfspeedtest: 1.3.4 -> 1.4.0
Date: Sat, 28 Jun 2025 14:53:11 +0000
Message-ID: <420774.patch.b1fef9bf2867@nixpkgs.nixlore.dev>
In-Reply-To: <420774@nixpkgs.nixlore.dev>
References: <420774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420774/commits/b1fef9bf286717c8cb7df1dd928eec645bd1faef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfspeedtest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cfspeedtest/package.nix b/pkgs/by-name/cf/cfspeedtest/package.nix
index c9decc92d1c0..4b23680fa22f 100644
--- a/pkgs/by-name/cf/cfspeedtest/package.nix
+++ b/pkgs/by-name/cf/cfspeedtest/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cfspeedtest";
-  version = "1.3.4";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "code-inflation";
     repo = "cfspeedtest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ea9qOAFP7+1UIrGASFiAPyem+VDVgzrgD44ELsXRzc=";
+    hash = "sha256-SHkRtI4mEKtdpgvQLvrfFjYYxzi03G0rAAAHOGbs5Og=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-uyLd4KQa9zWMCuurpdQv0OnCSguE180dm6FzHR+nC40=";
+  cargoHash = "sha256-4l6r5WEqLnew/5M7flYYPHaONDQFqXfNkN6Z1wn+Uzg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
