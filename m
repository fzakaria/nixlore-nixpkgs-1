From: "command_block" <mtf@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fishPlugins.fifc: 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Fri, 10 May 2024 10:06:51 +0000
Message-ID: <310552.patch.88e9b949f5b4@nixpkgs.nixlore.dev>
In-Reply-To: <310552@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552/commits/88e9b949f5b4dd2985d8e18b8ee2cf168029497b
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fifc.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
index a984c7b43c6b..f464333dd5ea 100644
--- a/pkgs/shells/fish/plugins/fifc.nix
+++ b/pkgs/shells/fish/plugins/fifc.nix
@@ -6,13 +6,13 @@
 }:
 buildFishPlugin rec {
   pname = "fifc";
-  version = "0.1.1";
+  version = "0.1.1-unstable-2024-04-07";
 
   src = fetchFromGitHub {
     owner = "gazorby";
     repo = "fifc";
-    rev = "v${version}";
-    hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
+    rev = "1bc301453f674ed21fac4979c65a9a4cb7f2af61";
+    hash = "sha256-14ORfbl18UOB6UszBHx7NKxnLdiJxUG7gzrtt0ZriCg=";
   };
 
   propagatedUserEnvPkgs = with pkgs; [
