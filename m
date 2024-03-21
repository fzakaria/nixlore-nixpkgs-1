From: "Matthias Queitsch" <matthias.queitsch@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bdt: add maintainer information
Date: Thu, 21 Mar 2024 18:02:31 +0000
Message-ID: <297786.patch.17cb55edc64a@nixpkgs.nixlore.dev>
In-Reply-To: <297786@nixpkgs.nixlore.dev>
References: <297786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297786/commits/17cb55edc64ac00a0fd05b445c4ac74df69cf4e6
X-GitHub-Login: matthias-Q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bd/bdt/package.nix b/pkgs/by-name/bd/bdt/package.nix
index d1413de83e41..997b15cee39f 100644
--- a/pkgs/by-name/bd/bdt/package.nix
+++ b/pkgs/by-name/bd/bdt/package.nix
@@ -15,11 +15,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-4KrFhchoIB2N89m7HrL0xj2Z+u/6/6Onxa2wIAX18Io=";
 
-  meta = {
+  meta = with lib; {
     description = "boring data tool. A CLI tool to query parquet, json and avro files";
     homepage = "https://github.com/datafusion-contrib/bdt";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
     mainProgram = "bdt";
-    maintainers = [];
+    maintainers = with maintainers; [ matthiasq ];
   };
 }
