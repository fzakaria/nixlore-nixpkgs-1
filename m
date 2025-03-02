From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heroic: add umu-launcher to fhsEnv
Date: Sun, 02 Mar 2025 16:44:28 +0000
Message-ID: <386424.patch.0a1cb045b175@nixpkgs.nixlore.dev>
In-Reply-To: <386424@nixpkgs.nixlore.dev>
References: <386424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386424/commits/0a1cb045b175fea881b40c4aab9205b7fbed9104
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/heroic/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index 25c9bf3c100f..6ffb8e0fc6c7 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -35,6 +35,7 @@ buildFHSEnv {
       perl
       psmisc
       python3
+      umu-launcher
       unzip
       which
       xorg.xrandr
