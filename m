From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] element-desktop: 1.11.87 -> 1.11.89
Date: Sat, 21 Dec 2024 04:51:03 +0000
Message-ID: <367004.patch.7d0e02a880e7@nixpkgs.nixlore.dev>
In-Reply-To: <367004@nixpkgs.nixlore.dev>
References: <367004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367004/commits/7d0e02a880e723411acae09a060ae06ed65c5fa4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/element-hq/element-desktop/releases/tag/v1.11.88
https://github.com/element-hq/element-desktop/releases/tag/v1.11.89
(cherry picked from commit a70782ddb4a9b7366a2becea10d796ebde22d875)
---
 .../networking/instant-messengers/element/pin.nix      | 10 +++++-----
 .../el/element-web-unwrapped/element-web-pin.nix       |  7 +++++++
 2 files changed, 12 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix

diff --git a/pkgs/applications/networking/instant-messengers/element/pin.nix b/pkgs/applications/networking/instant-messengers/element/pin.nix
index 2f12882e5ef0..7c765a5350d9 100644
--- a/pkgs/applications/networking/instant-messengers/element/pin.nix
+++ b/pkgs/applications/networking/instant-messengers/element/pin.nix
@@ -1,9 +1,9 @@
 {
-  "version" = "1.11.87";
+  "version" = "1.11.89";
   "hashes" = {
-    "desktopSrcHash" = "sha256-rIxuXMHQVJrbfWibpiIBmTkXKHrBqnTMiBYIP8VOIH4=";
-    "desktopYarnHash" = "05qs1an3mbqsfn1nmgwagp564lqvyrbkyj58z5h2cbczqbavnxxz";
-    "webSrcHash" = "sha256-FcXYwYCx//fqWuUKRqTTntlT7jVBD1Heayg4T7ACHmc=";
-    "webYarnHash" = "0anamnfm5g4nj7wp18byi49x38aia490qfard2d34myzjgiby8v3";
+    "desktopSrcHash" = "sha256-vZLM1AIMxDltB+GeQEcYifnaBC1+4wWkotPFuelHxT0=";
+    "desktopYarnHash" = "1n057ic4dzcyg3wfr8jj7vab00jg2d1m38y5zk1kab1pka163f1q";
+    "webSrcHash" = "sha256-ErhxNbe3uM97cmiOLtDeQwJT8RMWD2NKQ+q/VPU9+js=";
+    "webYarnHash" = "1wma1d2z5b1lhlh0vbnp30255gn4hvjpczsprg3s4y30716gsm44";
   };
 }
diff --git a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
new file mode 100644
index 000000000000..6bd45a77319d
--- /dev/null
+++ b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
@@ -0,0 +1,7 @@
+{
+  "version" = "1.11.89";
+  "hashes" = {
+    "webSrcHash" = "sha256-K9i5MxTJaX359qsnpfXZBZiNHbhCEy25plUPVUtbGQs=";
+    "webYarnHash" = "164smvrq9937x0pql20zdqab5w35fcidbywkzlyc5g4w7iwkd9kx";
+  };
+}
