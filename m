From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irori-unwrapped: add `aurelia` to wrapper
Date: Fri, 11 Dec 2026 15:40:31 +0000
Message-ID: <600858.patch.37625a95f4a8@nixpkgs.nixlore.dev>
In-Reply-To: <600858@nixpkgs.nixlore.dev>
References: <600858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600858/commits/37625a95f4a817753fb5a0d5df16081e58c08287
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 683636dcf653..febb516a8fe3 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   aria2,
+  aurelia,
   bubblewrap,
   cabextract,
   cacert,
@@ -127,6 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         lib.makeBinPath (
           [
             aria2 # BitTorrent downloads
+            aurelia # Steam installs and Workshop, opt-in
             bubblewrap # per-game sandbox
             cabextract # winetricks
             curl # winetricks
