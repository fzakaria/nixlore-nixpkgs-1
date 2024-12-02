From: "Riley Bruins" <ribru17@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ts_query_ls: 1.0.1 -> 1.4.1
Date: Mon, 02 Dec 2024 08:53:35 +0000
Message-ID: <361022.patch.85cabb41a9df@nixpkgs.nixlore.dev>
In-Reply-To: <361022@nixpkgs.nixlore.dev>
References: <361022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361022/commits/85cabb41a9dfe429efa34a6debb91795da86fe3e
X-GitHub-Login: ribru17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/ts_query_ls/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ts/ts_query_ls/package.nix b/pkgs/by-name/ts/ts_query_ls/package.nix
index e27a1aa42848..fa0f34de3448 100644
--- a/pkgs/by-name/ts/ts_query_ls/package.nix
+++ b/pkgs/by-name/ts/ts_query_ls/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "ts_query_ls";
-  version = "1.0.1";
+  version = "1.4.1";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -15,14 +15,13 @@ rustPlatform.buildRustPackage {
     owner = "ribru17";
     repo = "ts_query_ls";
     rev = "v${version}";
-    hash = "sha256-jhlFFNzGP9SNw4G2arGPQzQ7KQ4duCse/CQoK9lWaPk=";
+    hash = "sha256-BPPM21hRRWlCequoHiME+9FAp4JunfdEv6VF5b2gQKs=";
   };
 
   nativeBuildInputs = [ cmake ];
-  doCheck = false; # no tests
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-CgX8lPOX3ZvoSD4SuKR8MTpKvLrhIbzrXqlKrvY0xzE=";
+  cargoHash = "sha256-N7glMlrKotsHXvABYO2J0fNgpbxhsyU/5RWC9GVOwdA=";
 
   meta = {
     description = "LSP implementation for Tree-sitter's query files";
