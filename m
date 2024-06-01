From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: 0.15.19 -> 1.0.1
Date: Sat, 01 Jun 2024 04:38:00 +0000
Message-ID: <316331.patch.5faeae69fc8e@nixpkgs.nixlore.dev>
In-Reply-To: <316331@nixpkgs.nixlore.dev>
References: <316331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316331/commits/5faeae69fc8eaca6d1ff8468f56f062d1f6b9efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index 53907baed59d..ca31630767cc 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sozu";
-  version = "0.15.19";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = pname;
     rev = version;
-    hash = "sha256-9TSu27s/rnO48zEhBzaHaU3pHyIJ0LVZC8LBRhn0PNM=";
+    hash = "sha256-5JvJLjiZHz50skuFVAY/ZRJTgVhEPjjq10DYP09f+9I=";
   };
 
-  cargoHash = "sha256-h9igqV9YqMqRhqwsKYIji8WAVmcPQfErcPPm0PcDwss=";
+  cargoHash = "sha256-MIQZ3xiZwrGpcn6U/HMQNQqMajzrrrAc6lhqA+PTTVs=";
 
   nativeBuildInputs = [ protobuf ];
 
