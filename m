From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-rs: 0.3.2 -> 0.3.4
Date: Mon, 02 Dec 2024 07:21:03 +0000
Message-ID: <360995.patch.fcaf6fc65296@nixpkgs.nixlore.dev>
In-Reply-To: <360995@nixpkgs.nixlore.dev>
References: <360995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360995/commits/fcaf6fc65296bdf543422c89b4af8edb65b36ed0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/EricLBuehler/mistral.rs/compare/refs/tags/v0.3.2...v0.3.4

Changelog: https://github.com/EricLBuehler/mistral.rs/releases/tag/v0.3.4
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
