From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretalx: relax rules constraint
Date: Sun, 19 May 2024 00:02:18 +0000
Message-ID: <312761.patch.0b073454231a@nixpkgs.nixlore.dev>
In-Reply-To: <312761@nixpkgs.nixlore.dev>
References: <312761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312761/commits/0b073454231a19db2ee189cfcade1443228faaa9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index f3582c1b7fb5..4674812339ae 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -96,6 +96,7 @@ python.pkgs.buildPythonApplication rec {
     "pillow"
     "python-dateutil"
     "reportlab"
+    "rules"
   ];
 
   propagatedBuildInputs = with python.pkgs; [
