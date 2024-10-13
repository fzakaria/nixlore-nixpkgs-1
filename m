From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocf: 0.8.0 -> 0.9.0
Date: Sun, 13 Oct 2024 06:46:44 +0000
Message-ID: <348198.patch.79a2983ffb16@nixpkgs.nixlore.dev>
In-Reply-To: <348198@nixpkgs.nixlore.dev>
References: <348198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348198/commits/79a2983ffb16957569192a75271cf97079aa461b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocf/default.nix b/pkgs/development/ocaml-modules/ocf/default.nix
index 5e3c76be1a33..137589308e2b 100644
--- a/pkgs/development/ocaml-modules/ocf/default.nix
+++ b/pkgs/development/ocaml-modules/ocf/default.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "ocf";
-  version = "0.8.0";
+  version = "0.9.0";
   duneVersion = "3";
   minimalOCamlVersion = "4.03";
   src = fetchFromGitLab {
@@ -10,7 +10,7 @@ buildDunePackage rec {
     owner = "zoggy";
     repo = "ocf";
     rev = version;
-    sha256 = "sha256:00ap3q5yjqmpk87lxqv1j2wkc7583ynhjr1jjrfn9r0j2h9pfd60";
+    sha256 = "sha256-tTNpvncLO/WfcMbjqRfqzcdPv2Bd877fOU5AZlkkcXA=";
   };
 
   propagatedBuildInputs = [ yojson ];
