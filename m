From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_sozu:_0.15.19_=E2=86=92_1.0.2?=
Date: Fri, 07 Jun 2024 17:32:55 +0000
Message-ID: <318057.patch.eea41371c330@nixpkgs.nixlore.dev>
In-Reply-To: <318057@nixpkgs.nixlore.dev>
References: <318057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318057/commits/eea41371c3307df1fe23facbf4e80a99c39f640e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index 53907baed59d..6ce075dd5add 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sozu";
-  version = "0.15.19";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = pname;
     rev = version;
-    hash = "sha256-9TSu27s/rnO48zEhBzaHaU3pHyIJ0LVZC8LBRhn0PNM=";
+    hash = "sha256-ftM5PTxjyhYd2182HjaNeDC/ulZHoPBgE9O0MscotEs=";
   };
 
-  cargoHash = "sha256-h9igqV9YqMqRhqwsKYIji8WAVmcPQfErcPPm0PcDwss=";
+  cargoHash = "sha256-aC+0ZobFilRk3X20ubtEt9VdfySdQgBDy7TIvpttDEc=";
 
   nativeBuildInputs = [ protobuf ];
 
