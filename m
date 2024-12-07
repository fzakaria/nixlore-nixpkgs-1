From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trueseeing: 2.2.4 -> 2.2.5
Date: Sat, 07 Dec 2024 05:36:32 +0000
Message-ID: <362700.patch.7053f294538b@nixpkgs.nixlore.dev>
In-Reply-To: <362700@nixpkgs.nixlore.dev>
References: <362700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362700/commits/7053f294538bee194bfc64a2b2906a3bd03a374f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trueseeing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trueseeing/package.nix b/pkgs/by-name/tr/trueseeing/package.nix
index 2a5001a41a51..7cfff66aa91d 100644
--- a/pkgs/by-name/tr/trueseeing/package.nix
+++ b/pkgs/by-name/tr/trueseeing/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "trueseeing";
-  version = "2.2.4";
+  version = "2.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alterakey";
     repo = "trueseeing";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-2KELqHa6lw9wdJBaC90vTZSjD7tfkr3K6yDNhqBQrR0=";
+    tag = "v${version}";
+    hash = "sha256-EDnE1BK/nl3nqkan4gmSsP7vqkuMNJ5+oN09ZnQzsy0=";
   };
 
   build-system = with python3.pkgs; [
