From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] restate: 1.2.0 -> 1.2.1
Date: Sat, 15 Feb 2025 19:20:39 +0000
Message-ID: <382395.patch.1af3b9f30241@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395/commits/1af3b9f3024135ff3189250e03719546f3d52ec9
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index 9f03c83bfe89..3f71872cf6d5 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -17,23 +17,23 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "restate";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "restatedev";
     repo = "restate";
     tag = "v${version}";
-    hash = "sha256-omkugB/8V97QoUYBgag5LdqkqfNsM6P4Az9yWJjoRxw=";
+    hash = "sha256-MrWhG4J4UBTfDrrkOIotfVhBawtkQ5tfIiaHJYKY3Og=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-zAN/8a+UTPxUpzSTgqK5WVgYjen5yn0/XSTiJtBZPj0=";
+  cargoHash = "sha256-smNiHs230Pth0iS5mlQ0XBgu4oHE+Gvqh5Uozuc1hwM=";
 
   env = {
     PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
 
-    VERGEN_GIT_COMMIT_DATE = "2025-02-15";
+    VERGEN_GIT_COMMIT_DATE = "2025-02-27";
     VERGEN_GIT_SHA = "v${version}";
 
     # rustflags as defined in the upstream's .cargo/config.toml
