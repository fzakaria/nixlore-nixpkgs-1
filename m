From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] recyclarr: 7.1.1 -> 7.2.1
Date: Thu, 22 Aug 2024 10:51:39 +0000
Message-ID: <336519.patch.aa0a1fb30e05@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/aa0a1fb30e055afa4849667edb062f0ebc7a3208
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/recyclarr/default.nix |  4 +-
 pkgs/tools/video/recyclarr/deps.nix    | 62 +++++++++++++++-----------
 2 files changed, 38 insertions(+), 28 deletions(-)

diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
index 5e1a952c311e..86108f1c80a5 100644
--- a/pkgs/tools/video/recyclarr/default.nix
+++ b/pkgs/tools/video/recyclarr/default.nix
@@ -20,13 +20,13 @@ let
 in
 buildDotnetModule rec {
   pname = "recyclarr";
-  version = "7.1.1";
+  version = "7.2.1";
 
   src = fetchFromGitHub {
     owner = "recyclarr";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-0VPoCvhZQGMu8wZzQIk54J2OTlxe7+h/9QOxx+HuL+c=";
+    hash = "sha256-KXFGT1fprRKN+V+3k0hpjjaI/xpw6UDAk+jj9zMek7k=";
   };
 
   projectFile = "Recyclarr.sln";
diff --git a/pkgs/tools/video/recyclarr/deps.nix b/pkgs/tools/video/recyclarr/deps.nix
index dd98a9e8c02c..3009c268aacd 100644
--- a/pkgs/tools/video/recyclarr/deps.nix
+++ b/pkgs/tools/video/recyclarr/deps.nix
@@ -90,8 +90,8 @@
   })
   (fetchNuGet {
     pname = "dotnet-sonarscanner";
-    version = "6.2.0";
-    hash = "sha256-sgTpr0LD5Kg+LPIatU6ptbNGLknNA4bVp0SnCJAuBWk=";
+    version = "7.1.1";
+    hash = "sha256-fMx2rfRlqpD7Urg+earDe5oDnQBn3zeItzXHxXDEkdA=";
   })
   (fetchNuGet {
     pname = "DynamicData";
@@ -110,8 +110,8 @@
   })
   (fetchNuGet {
     pname = "FluentAssertions.Analyzers";
-    version = "0.32.0";
-    hash = "sha256-Iu5qjWXUtIFalhkWeAqpDsWjtzSxRIFwHohzwljUzKI=";
+    version = "0.33.0";
+    hash = "sha256-WSGenEf1BhnaphCavY6770vhqvp+1AebjO5UbXBn8BY=";
   })
   (fetchNuGet {
     pname = "FluentValidation";
@@ -135,13 +135,13 @@
   })
   (fetchNuGet {
     pname = "GitVersion.MsBuild";
-    version = "6.0.0-rc.1";
-    hash = "sha256-Hb1dpMggRB1/Iiqs0R/n+jlS6Nfi7xiycWY/Hr7EnXM=";
+    version = "6.0.0";
+    hash = "sha256-Ve9Ys4u+p8uYBSvX7vT6Qpile6Fj7q3y0sHNIMaue90=";
   })
   (fetchNuGet {
     pname = "GitVersion.Tool";
-    version = "6.0.0-rc.1";
-    hash = "sha256-fGyQbebqhWrlvXbRDA2XwPTCkUR9vu6/+O+q2MJCfs8=";
+    version = "6.0.0";
+    hash = "sha256-aee5HFhFfkmJnkoDnP/rZJpn/7McS3PQIlrAJKSRqnk=";
   })
   (fetchNuGet {
     pname = "Microsoft.AspNetCore.Authorization";
@@ -193,6 +193,11 @@
     version = "8.0.6";
     hash = "sha256-lsfqs4xc6OlB2vgjIsf3vL2OodM6bp5JDhUbOBjDfJ0=";
   })
+  (fetchNuGet {
+    pname = "Microsoft.Bcl.HashCode";
+    version = "1.1.1";
+    hash = "sha256-gP6ZhEsjjbmw6a477sm7UuOvGFFTxZYfRE2kKxK8jnc=";
+  })
   (fetchNuGet {
     pname = "Microsoft.CodeCoverage";
     version = "17.10.0";
@@ -345,8 +350,8 @@
   })
   (fetchNuGet {
     pname = "MudBlazor";
-    version = "7.0.0";
-    hash = "sha256-1a/Tw3/1zxZqg0tWYKJuPrll7uD1pHit1wkKA7jhzyM=";
+    version = "7.3.0";
+    hash = "sha256-EiHcGTTSi1ID9GpjyDGX3nqPc/fz4Xx5H6udqinRGHs=";
   })
   (fetchNuGet {
     pname = "NETStandard.Library";
@@ -380,8 +385,8 @@
   })
   (fetchNuGet {
     pname = "NUnit3TestAdapter";
-    version = "4.5.0";
-    hash = "sha256-ER3ogl0L5FYyc6pVVPY1ch+AQxG/WgFcnWECnYQJPes=";
+    version = "4.6.0";
+    hash = "sha256-9Yav2fYhC4w0OgsyUwU4/5rDy4FVDTpKnWHuwl/uKJQ=";
   })
   (fetchNuGet {
     pname = "Reactive.Wasm";
@@ -670,8 +675,8 @@
   })
   (fetchNuGet {
     pname = "Serilog";
-    version = "4.0.0";
-    hash = "sha256-j8hQ5TdL1TjfdGiBO9PyHJFMMPvATHWN1dtrrUZZlNw=";
+    version = "4.0.1";
+    hash = "sha256-yenpr50Qf+nq1nrqyg3TKJqOroSyIKHke/9nfkA3wYg=";
   })
   (fetchNuGet {
     pname = "Serilog.AspNetCore";
@@ -755,8 +760,8 @@
   })
   (fetchNuGet {
     pname = "SuperLinq";
-    version = "6.1.0";
-    hash = "sha256-K16E3gWOn1rpwfOIhkQy1kpp5MQT/J7xlysNc+V73uQ=";
+    version = "6.2.0";
+    hash = "sha256-0/AafkTiNgL0ykpooSm6j3i23I+QXenv1f6m9j+O+0g=";
   })
   (fetchNuGet {
     pname = "System.AppContext";
@@ -938,6 +943,11 @@
     version = "4.3.0";
     hash = "sha256-+3pvhZY7rip8HCbfdULzjlC9FPZFpYoQxhkcuFm2wk8=";
   })
+  (fetchNuGet {
+    pname = "System.Memory";
+    version = "4.5.5";
+    hash = "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI=";
+  })
   (fetchNuGet {
     pname = "System.Net.Http";
     version = "4.3.4";
@@ -1135,8 +1145,8 @@
   })
   (fetchNuGet {
     pname = "System.Text.Json";
-    version = "8.0.3";
-    hash = "sha256-ljBBGkResXv3MbrA14hR6QXo8SFLLV52GkpA+wxKdEo=";
+    version = "8.0.4";
+    hash = "sha256-g5oT7fbXxQ9Iah1nMCr4UUX/a2l+EVjJyTrw3FTbIaI=";
   })
   (fetchNuGet {
     pname = "System.Text.RegularExpressions";
@@ -1195,8 +1205,8 @@
   })
   (fetchNuGet {
     pname = "TestableIO.System.IO.Abstractions";
-    version = "21.0.22";
-    hash = "sha256-900+hyDm/wCd7iD5hnPJue/In/ZcA3NlGNk9kHWLoX0=";
+    version = "21.0.29";
+    hash = "sha256-OFpu9RcDRPLYntQyesBevoG1XxyH96ukHOH0uXqO5ls=";
   })
   (fetchNuGet {
     pname = "TestableIO.System.IO.Abstractions.Extensions";
@@ -1205,17 +1215,17 @@
   })
   (fetchNuGet {
     pname = "TestableIO.System.IO.Abstractions.TestingHelpers";
-    version = "21.0.22";
-    hash = "sha256-JJBrSeJqbToasDwNGAnJb3dconq2Co9B8yXfblGrWBo=";
+    version = "21.0.29";
+    hash = "sha256-sKg6VRcMUte8trnul49z28B5XpdZr30YzvQYqtNuYXo=";
   })
   (fetchNuGet {
     pname = "TestableIO.System.IO.Abstractions.Wrappers";
-    version = "21.0.22";
-    hash = "sha256-xDe16iGy2i0SyYnlauFxZMTUx44PM+kas+jRtagDV50=";
+    version = "21.0.29";
+    hash = "sha256-2q1HzbyRPIm6VKYzZzZnkXBJzV8S+HBtT6Lej1pv84Y=";
   })
   (fetchNuGet {
     pname = "YamlDotNet";
-    version = "15.3.0";
-    hash = "sha256-2rdemzEc4cGKfmYRTRfT0HXjllRs22qXac+UE400klU=";
+    version = "16.0.0";
+    hash = "sha256-wCKzDkAuIpQ65MKe39Zn/K8iX8FKdkw49OHIi7m6GHU=";
   })
 ]
