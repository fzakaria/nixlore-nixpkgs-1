From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/movim: add aarch64-linux to testing
Date: Tue, 25 Feb 2025 15:04:40 +0000
Message-ID: <385040.patch.a926cb8519d0@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040/commits/a926cb8519d0d76ec7b65121990bc12301e428ab
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/movim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/web-apps/movim/default.nix b/nixos/tests/web-apps/movim/default.nix
index 8274a390990e..b7c253130861 100644
--- a/nixos/tests/web-apps/movim/default.nix
+++ b/nixos/tests/web-apps/movim/default.nix
@@ -7,6 +7,7 @@ let
   supportedSystems = [
     "x86_64-linux"
     "i686-linux"
+    "aarch64-linux"
   ];
 in
 {
