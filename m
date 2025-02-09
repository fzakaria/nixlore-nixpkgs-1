From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.biometryd: Link upstream issue about boost compat
Date: Sun, 09 Feb 2025 07:05:50 +0000
Message-ID: <380547.patch.fa9d3e6a1c0e@nixpkgs.nixlore.dev>
In-Reply-To: <380547@nixpkgs.nixlore.dev>
References: <380547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380547/commits/fa9d3e6a1c0ec401291bb431c33a19a385889e7d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/biometryd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/services/biometryd/default.nix b/pkgs/desktops/lomiri/services/biometryd/default.nix
index 3c590f7d2bf5..0636f116e452 100644
--- a/pkgs/desktops/lomiri/services/biometryd/default.nix
+++ b/pkgs/desktops/lomiri/services/biometryd/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   gitUpdater,
   testers,
-  # Pin Boost 1.86 due to use of boost::asio::io_service.
+  # https://gitlab.com/ubports/development/core/biometryd/-/issues/8
   boost186,
   cmake,
   cmake-extras,
