From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] enable backtrace
Date: Mon, 10 Feb 2025 18:10:43 +0000
Message-ID: <380960.patch.23f5eb6458c9@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960/commits/23f5eb6458c9062f63ffea0f5f0df859ed1b0276
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index c066d9ddca3a..0e84045df621 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -54,6 +54,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   env.ASSET_OUT_DIR = "/tmp/";
+  env.RUST_BACKTRACE = "full";
 
   doCheck = true;
 
