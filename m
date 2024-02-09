From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] darwin.apple_sdk_10_12: add Libsystem
Date: Fri, 09 Feb 2024 23:30:18 +0000
Message-ID: <287609.patch.2573f2c44a60@nixpkgs.nixlore.dev>
In-Reply-To: <287609@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609/commits/2573f2c44a604d24bed51772eea68c5a52d292d1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index 962f7f681c49..b6c37d5663f3 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -352,5 +352,7 @@ in rec {
 
   inherit darwin-stubs;
 
+  inherit (pkgs.darwin) Libsystem;
+
   inherit sdk;
 }
