From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update auto-cpufreq
Date: Fri, 24 Nov 2023 16:26:19 +0000
Message-ID: <269671.patch.1d3cc125b4aa@nixpkgs.nixlore.dev>
In-Reply-To: <269671@nixpkgs.nixlore.dev>
References: <269671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269671/commits/1d3cc125b4aa6d6fed7b8cdb34ae317036c2601d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 4c15908eab19..0ec3509ea799 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
-  version = "1.9.9";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
