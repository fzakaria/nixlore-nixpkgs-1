From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gurk-rs: prefer tag rather than rev for fetchFromGitHub
Date: Tue, 24 Dec 2024 16:06:32 +0000
Message-ID: <367951.patch.c8acc7dce0ac@nixpkgs.nixlore.dev>
In-Reply-To: <367951@nixpkgs.nixlore.dev>
References: <367951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367951/commits/c8acc7dce0ac63be8b758316e473f844dfe833cd
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduced in 7822cb34f86bcdd0b9f31f2955062216857a6757
---
 .../networking/instant-messengers/gurk-rs/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
index 22f5345db851..ef466182c9bd 100644
--- a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "boxdot";
     repo = "gurk-rs";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-FPbEtk2A7qs/85VsmfV1uPsVZ7V5WKhMKeWrzUt5L4w=";
   };
 
