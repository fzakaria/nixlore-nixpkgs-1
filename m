From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-rs: 0.3.2 -> 0.3.4
Date: Sun, 01 Dec 2024 13:20:36 +0000
Message-ID: <360763.patch.0eeb91c923fe@nixpkgs.nixlore.dev>
In-Reply-To: <360763@nixpkgs.nixlore.dev>
References: <360763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360763/commits/0eeb91c923fefe3b6aca7d869fcbead29d3582b0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index 943a1c1e4e6d..afe797c699a8 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -83,17 +83,17 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "mistral-rs";
-  version = "0.3.2";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "EricLBuehler";
     repo = "mistral.rs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aflzpJZ48AFBqNTssZl2KxkspQb662nGkEU6COIluxk=";
+    hash = "sha256-45Y1nUtMhlQWMUtu2GnUDt8bramfEcoPrfzrOhvP2yo=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-USp8siEXVjtkPoCHfQjDYPtgLfNHcy02LSUNdwDbxgs=";
+  cargoHash = "sha256-ezSpmD7ybIdWyWnMeIGCDV9qCNM+TkZd3BZxk7wLAJ0=";
 
   nativeBuildInputs = [
     pkg-config
