From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 9.0.0 -> 9.0.1
Date: Sat, 29 Mar 2025 20:54:09 +0000
Message-ID: <394429.patch.80a950affbed@nixpkgs.nixlore.dev>
In-Reply-To: <394429@nixpkgs.nixlore.dev>
References: <394429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394429/commits/80a950affbedb25aae90114c2409379c237014e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/versions.nix    | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 900d4ff84377..895e55e2f2e4 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -3,23 +3,23 @@
 {
   "kicad" = {
     kicadVersion = {
-      version =			"9.0.0";
+      version =			"9.0.1";
       src = {
-        rev =			"ccafeabf1503a778a283eabe40fa0760aa5bc83c";
-        sha256 =		"0rr4k5hx4kjbfi4q3jdhamv1gjb0b1nwmmrrdg7ig18335bpw14s";
+        rev =			"eb0a9f7b5b8f26024310bd02367f8414d6c80734";
+        sha256 =		"14g4ns2fxigzz1z4chcnaz2b8f4jkdmd56mnlpdq8nld8q84hywk";
       };
     };
     libVersion = {
-      version =			"9.0.0";
+      version =			"9.0.1";
       libSources = {
-        symbols.rev =		"e1c3371228f97b36c6fd61b66d056184930f078e";
-        symbols.sha256 =	"0l8da2ix917jlsj6v5zclc1cb5pvjaxwmys0gjdv55ic31hhfyyw";
-        templates.rev =		"3ed4538b0f965d821df63a5fffc4441e723cfe7f";
+        symbols.rev =		"f8789bb729b5ed7ddc6a45b68563157e3a070944";
+        symbols.sha256 =	"1q8vq4dwnhryizidx0s3x8p4yjhj3hbjhd40zy1pynkf1p174d7n";
+        templates.rev =		"793b29a36c6b11a11d3bb417cf508a48b8c6ebb8";
         templates.sha256 =	"0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev =	"ef91963f57028aa095f2d0c4239ba994ea822f73";
-        footprints.sha256 =	"16zslgvjg4swgkkvnd9fmiks3wzg63364d03hixiyzcpjlgk2bbk";
-        packages3d.rev =	"b40831fd7ea2ca8f9c7282143dbb7d2f5015cd69";
-        packages3d.sha256 =	"0bg54lg1iw01gw06ajg34y7x4y36wm6ls3jnpjy13i18d4ik77g4";
+        footprints.rev =	"b5974927427a886128e5ba7a8adc285a751261d1";
+        footprints.sha256 =	"0xqjnvbf032l191spfdh6g579jfhlpyr7pg53pkqdhzz053j3rlz";
+        packages3d.rev =	"b1fd04f841f0d88b025be7357482cf7f48de4dae";
+        packages3d.sha256 =	"1xgwd9srp93pj4pnskk3cnkbx57n6kvmlk7qwi3fl6wim3kxfcj2";
       };
     };
   };
