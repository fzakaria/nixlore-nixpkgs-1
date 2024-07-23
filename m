From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graylog-5_2: 5.2.7 -> 5.2.9
Date: Tue, 23 Jul 2024 20:00:25 +0000
Message-ID: <329492.patch.5555ad6b3bd0@nixpkgs.nixlore.dev>
In-Reply-To: <329492@nixpkgs.nixlore.dev>
References: <329492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329492/commits/5555ad6b3bd0f860947b1f6b1cdf7d88209c06ac
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aabff57ea6ccd808bc4257cbe70adaa9ed3b4641)
---
 pkgs/tools/misc/graylog/5.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/graylog/5.2.nix b/pkgs/tools/misc/graylog/5.2.nix
index e70ac7c4663e..09533496d59f 100644
--- a/pkgs/tools/misc/graylog/5.2.nix
+++ b/pkgs/tools/misc/graylog/5.2.nix
@@ -2,8 +2,8 @@
 let
   buildGraylog = callPackage ./graylog.nix {};
 in buildGraylog {
-  version = "5.2.7";
-  hash = "sha256-so9IHX0r3dmj5wLrLtQgrcXk+hu6E8/1d7wJu1XDcVA=";
+  version = "5.2.9";
+  hash = "sha256-xvKFHAWUb1cqARWH57AOEdRzj5W7n0AgIUkEOBuRumo=";
   maintainers = [ lib.maintainers.f2k1de ];
   license = lib.licenses.sspl;
 }
