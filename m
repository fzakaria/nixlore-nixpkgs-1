From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.stdenv: propagate bmake from stage 1 (for darwin.locale)
Date: Thu, 10 Oct 2024 23:32:37 +0000
Message-ID: <347817.patch.840a4f7771a0@nixpkgs.nixlore.dev>
In-Reply-To: <347817@nixpkgs.nixlore.dev>
References: <347817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347817/commits/840a4f7771a0cb177695ca4c556e10b778929b49
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 393fafaa7564..5a3ef15e392d 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -238,6 +238,7 @@ let
       autoconf
       automake
       bison
+      bmake
       brotli
       cmake
       cpio
