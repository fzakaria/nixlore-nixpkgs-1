From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazelisk: doCheck = true
Date: Sun, 30 Mar 2025 15:01:27 +0000
Message-ID: <394633.patch.164be9bf3983@nixpkgs.nixlore.dev>
In-Reply-To: <394633@nixpkgs.nixlore.dev>
References: <394633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394633/commits/164be9bf39831cc9da2882e9f9c4fbd20ab0b5cb
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazelisk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazelisk/package.nix b/pkgs/by-name/ba/bazelisk/package.nix
index 8d01a493308f..85018dfb7ce5 100644
--- a/pkgs/by-name/ba/bazelisk/package.nix
+++ b/pkgs/by-name/ba/bazelisk/package.nix
@@ -17,8 +17,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-kXv7q32cFD9mwWsFaod7QPn3el72P4ugVc4DGwez8v0=";
 
-  doCheck = false;
-
   ldflags = [
     "-s"
     "-w"
