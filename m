From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang_26: 26.2.5.12 -> 26.2.5.13
Date: Mon, 16 Jun 2025 14:35:21 +0000
Message-ID: <417257.patch.81e8062bd3ed@nixpkgs.nixlore.dev>
In-Reply-To: <417257@nixpkgs.nixlore.dev>
References: <417257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417257/commits/81e8062bd3edf22af9124656e3a07045734696c3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-26.2.5.13
https://cna.erlef.org/cves/cve-2025-4748.html
Diff: https://github.com/erlang/otp/compare/OTP-26.2.5.12...OTP-26.2.5.13
(cherry picked from commit 56dbc986a9d40ce84f00c0c93ecc3edad6dfc61e)
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index e8c1ea129030..b18854070055 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "26.2.5.12";
-  sha256 = "sha256-q7rG83ioR0/bnAEzJZx5S17pQ91nE8R5+odHPVXngAI=";
+  version = "26.2.5.13";
+  sha256 = "sha256-imgI9qgAi17wN/QHVC3JKrmOArq3i2k+xMg8yBK2VrQ=";
 }
