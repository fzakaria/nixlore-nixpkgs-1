From: "aikooo7" <prozinhopro1973@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nodePackages.graphite-cli:_1.0.9_=E2=86=92_1.1.2?=
Date: Tue, 16 Jan 2024 01:05:06 +0000
Message-ID: <281251.patch.216f18e84e84@nixpkgs.nixlore.dev>
In-Reply-To: <281251@nixpkgs.nixlore.dev>
References: <281251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281251/commits/216f18e84e84e25cd96a5ab89bc3db70932283c4
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a7e1580f8d58..b80b0b8a3448 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -99638,10 +99638,10 @@ in
   "@withgraphite/graphite-cli" = nodeEnv.buildNodePackage {
     name = "_at_withgraphite_slash_graphite-cli";
     packageName = "@withgraphite/graphite-cli";
-    version = "1.0.9";
+    version = "1.1.2";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@withgraphite/graphite-cli/-/graphite-cli-1.0.9.tgz";
-      sha512 = "RQj9MouC+o746pXW7p9IvYg2iehYQsd1xxi42BCR5MvSEPf7TQNmmAuxDsB1pthkL40e+bXktitXUtRFeKg/9g==";
+      url = "https://registry.npmjs.org/@withgraphite/graphite-cli/-/graphite-cli-1.1.2.tgz";
+      sha512 = "nkD9JYrfOtG+xYO1lvMKCRNZ0G2tF4Zv7AcA9OxLYZSr7kRQRfYjmmieiTtju7jrhorMrFfdg5yh0lwVxM7eow==";
     };
     dependencies = [
       sources."ansi-regex-5.0.1"
