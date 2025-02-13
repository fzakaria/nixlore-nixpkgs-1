From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] timew-sync-client: 1.0.1-unstable-2024-08-05 -> 1.1
Date: Thu, 13 Feb 2025 22:06:22 +0000
Message-ID: <381874.patch.a09044eb2cc7@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/a09044eb2cc7bb829a799e627f9285d2fd968c91
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timew-sync-client/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/timew-sync-client/package.nix b/pkgs/by-name/ti/timew-sync-client/package.nix
index 1635865e33f0..7ad8a4c9c418 100644
--- a/pkgs/by-name/ti/timew-sync-client/package.nix
+++ b/pkgs/by-name/ti/timew-sync-client/package.nix
@@ -4,15 +4,15 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "timew-sync-client";
-  version = "1.0.1-unstable-2024-08-05";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "timewarrior-synchronize";
     repo = "timew-sync-client";
-    rev = "de3442bd29b071f54cd1e10af99f3378a83b4794";
-    hash = "sha256-AKRAMEUTIPvR+kaEZZYjd4II2KzYZTwRgGzFMGD5aio=";
+    rev = "v${version}";
+    hash = "sha256-8Bw+BI7EiW9UcHo6gaDthX4VH4kAlycm4EvAJEEAOWc=";
   };
 
   pyproject = true;
