From: "Kevin_Chen" <108531516+Kevin-2483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] easytier : 2.0.0 -> 2.0.3
Date: Sun, 13 Oct 2024 12:40:49 +0000
Message-ID: <348251.patch.5fa6e9b71ae3@nixpkgs.nixlore.dev>
In-Reply-To: <348251@nixpkgs.nixlore.dev>
References: <348251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348251/commits/5fa6e9b71ae3ee0fa78adf6952b8dcfe80392422
X-GitHub-Login: BeyondtheApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 68f63261c8a6..a52f90bf87dd 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -9,18 +9,18 @@
   withQuic ? false, # with QUIC protocol support
 }:
 
-rustPlatform.buildRustPackage rec {
   pname = "easytier";
-  version = "2.0.0";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "EasyTier";
     repo = "EasyTier";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Qej6g9oxY6Wvv7jbyK9TN7QE7sfrdref7XPj10mSKUg=";
+    hash = "sha256-0bS2VzddRZcFGmHugR0yXHjHqz06tpL4+IhQ6ReaU4Y=";
   };
 
-  cargoHash = "sha256-UegTL9ZdqLQYtcg8sJSGkie3ezt9OFMX0iVm/B1D91I=";
+  cargoHash = "sha256-AkEgEymgq2asxT4oR+NtGe8bUEPRUskVvwIJYrCD7xs=";
+
 
   nativeBuildInputs = [ protobuf ];
 
