From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beatsabermodmanager: format using nixfmt
Date: Wed, 13 Nov 2024 06:28:58 +0000
Message-ID: <355597.patch.783a860caaed@nixpkgs.nixlore.dev>
In-Reply-To: <355597@nixpkgs.nixlore.dev>
References: <355597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355597/commits/783a860caaedbeacd073537550307fb026b636b6
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beatsabermodmanager/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
index 19266c0d8adf..8375080edf88 100644
--- a/pkgs/by-name/be/beatsabermodmanager/package.nix
+++ b/pkgs/by-name/be/beatsabermodmanager/package.nix
@@ -21,10 +21,12 @@ buildDotnetModule {
     fetchSubmodules = true; # It vendors BSIPA-Linux
   };
 
-  dotnet-sdk = with dotnetCorePackages; combinePackages [
-    sdk_8_0
-    sdk_6_0
-  ];
+  dotnet-sdk =
+    with dotnetCorePackages;
+    combinePackages [
+      sdk_8_0
+      sdk_6_0
+    ];
 
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
