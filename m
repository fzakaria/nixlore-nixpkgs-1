From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npins: 0.2.4 -> 0.3.0
Date: Fri, 14 Mar 2025 22:24:01 +0000
Message-ID: <389960.patch.7803dc04a176@nixpkgs.nixlore.dev>
In-Reply-To: <389960@nixpkgs.nixlore.dev>
References: <389960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389960/commits/7803dc04a1761490eafc995093e1d944bd8f93bd
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npins/package.nix  |  2 +-
 pkgs/by-name/np/npins/sources.json | 12 +++++++-----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index f54fbe449bcb..dea276b1af31 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
   src = passthru.mkSource sources.npins;
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-RUtWpZYaydXzF7gcROiIr04K7+Usq9iHAQwnv3ELqLI=";
+  cargoHash = "sha256-HnX7dkWLxa3DARXG8y9OVBRwvwgxwRIs4mWK3VNblG0=";
 
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin (
     with darwin.apple_sdk.frameworks;
diff --git a/pkgs/by-name/np/npins/sources.json b/pkgs/by-name/np/npins/sources.json
index f7faf4210d72..20fa6f622f80 100644
--- a/pkgs/by-name/np/npins/sources.json
+++ b/pkgs/by-name/np/npins/sources.json
@@ -9,11 +9,13 @@
       },
       "pre_releases": false,
       "version_upper_bound": null,
-      "version": "0.2.4",
-      "revision": "181da464f7edb5e675dd96cc25d611760796a739",
-      "url": "https://api.github.com/repos/andir/npins/tarball/0.2.4",
-      "hash": "04155dr6i1gy2zgy49v8zm75sn1akm83l4x8h6cxvxyk1l2abn4q"
+      "release_prefix": null,
+      "submodules": false,
+      "version": "0.3.0",
+      "revision": "6cc1930e703698487bd703258126435a536ca492",
+      "url": "https://api.github.com/repos/andir/npins/tarball/0.3.0",
+      "hash": "1450ddp5gm3n5jvg64v9rc2jvf9za79fv4dmac5m8d47l0iblfcx"
     }
   },
-  "version": 3
+  "version": 5
 }
