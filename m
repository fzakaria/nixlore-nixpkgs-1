From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] botan2: 2.19.4 -> 2.19.5
Date: Wed, 17 Jul 2024 09:04:38 +0000
Message-ID: <327865.patch.3fd3ce5c7db3@nixpkgs.nixlore.dev>
In-Reply-To: <327865@nixpkgs.nixlore.dev>
References: <327865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327865/commits/3fd3ce5c7db3fd9c14ab7c970a39f432467ecc1a
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://botan.randombit.net/news.html#version-2-19-5-2024-07-08

CVEs fixed:
- CVE-2024-34702: Fix a DoS caused by excessive name constraints. (GH #4187)
- CVE-2024-39312: Fix a name constraint processing error, where if permitted
  and excluded rules both applied to a certificate, only the permitted rules would be checked. (GH #4187)

Other changes:
- Fix a crash in OCB

The authors of botan also added the following to the changelog:
"A reminder that Botan2 reaches end of life at the end of 2024"

Signed-off-by: Markus Theil <theil.markus@gmail.com>
(cherry picked from commit 4e5416b094a0c64e6c9ab97891247f06e42519c1)
---
 pkgs/development/libraries/botan/2.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/2.0.nix b/pkgs/development/libraries/botan/2.0.nix
index c9a45218dfb4..c14fdb4cef1f 100644
--- a/pkgs/development/libraries/botan/2.0.nix
+++ b/pkgs/development/libraries/botan/2.0.nix
@@ -2,6 +2,6 @@
 
 callPackage ./generic.nix (args // {
   baseVersion = "2.19";
-  revision = "4";
-  hash = "sha256-WjqI72Qz6XvKsO+h7WDGGX5K2p2dMLwcR0N7+JuX8nY=";
+  revision = "5";
+  hash = "sha256-3+6g4KbybWckxK8B2pp7iEh62y2Bunxy/K9S21IsmtQ=";
 })
