From: "Kevin_Chen" <108531516+Kevin-2483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update easytier from 2.0.0 to 2.0.3
Date: Sun, 13 Oct 2024 12:40:51 +0000
Message-ID: <348251.patch.3ebb157bbcab@nixpkgs.nixlore.dev>
In-Reply-To: <348251@nixpkgs.nixlore.dev>
References: <348251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348251/commits/3ebb157bbcab39903de54a7fb58f9d23f718dfe4
X-GitHub-Login: BeyondtheApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index a52f90bf87dd..d71d125afaf8 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -8,6 +8,7 @@
   darwin,
   withQuic ? false, # with QUIC protocol support
 }:
+rustPlatform.buildRustPackage rec {
 
   pname = "easytier";
   version = "2.0.3";
