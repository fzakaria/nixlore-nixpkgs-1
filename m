From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: add pyasyncore to propogatedBuildInputs
Date: Mon, 08 Jul 2024 15:59:04 +0000
Message-ID: <325571.patch.7d671f319600@nixpkgs.nixlore.dev>
In-Reply-To: <325571@nixpkgs.nixlore.dev>
References: <325571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325571/commits/7d671f319600a140c266253db82125bec1c6af2b
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index bfc4d2963236..bbc956e15607 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -37,6 +37,7 @@ python3Packages.buildPythonPackage rec {
     poetry-dynamic-versioning
     setuptools
     pyinotify
+    pyasyncore
   ];
 
   doCheck = false;
