From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.emulateApp: add meta.mainProgram
Date: Tue, 21 Jan 2025 10:12:27 +0000
Message-ID: <375483.patch.bca581271636@nixpkgs.nixlore.dev>
In-Reply-To: <375483@nixpkgs.nixlore.dev>
References: <375483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375483/commits/bca581271636675d7c741d44ec5f4f3b2f479d1e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/emulate-app.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
index 9d568a765d3a..e215d4981af7 100644
--- a/pkgs/development/mobile/androidenv/emulate-app.nix
+++ b/pkgs/development/mobile/androidenv/emulate-app.nix
@@ -194,4 +194,6 @@ stdenv.mkDerivation {
     EOF
     chmod +x $out/bin/run-test-emulator
   '';
+
+  meta.mainProgram = "run-test-emulator";
 }
