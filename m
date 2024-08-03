From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretalx: relax whitenoise
Date: Sat, 03 Aug 2024 19:27:57 +0000
Message-ID: <332063.patch.4f52beaa9e4d@nixpkgs.nixlore.dev>
In-Reply-To: <332063@nixpkgs.nixlore.dev>
References: <332063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332063/commits/4f52beaa9e4d3d7d7fa87a9fa2db2b1068269c8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index e3838cdb7d8f..02af5de36b4d 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -111,6 +111,7 @@ python.pkgs.buildPythonApplication rec {
     "reportlab"
     "requests"
     "rules"
+    "whitenoise"
   ];
 
   propagatedBuildInputs = with python.pkgs; [
