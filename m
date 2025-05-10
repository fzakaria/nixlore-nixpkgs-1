From: "Artur Sannikov" <40318410+artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiqc: 1.26 -> 1.28
Date: Sat, 10 May 2025 09:55:18 +0000
Message-ID: <405849.patch.6344febe8bcc@nixpkgs.nixlore.dev>
In-Reply-To: <405849@nixpkgs.nixlore.dev>
References: <405849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405849/commits/6344febe8bcc3b1460429b04af0827b90a53eee0
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiqc/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
index 8ddbe69464cb..ca3c29e213ac 100644
--- a/pkgs/by-name/mu/multiqc/package.nix
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "multiqc";
-  version = "1.26";
+  version = "1.28";
 
   # Two data sources. One for the code, another for the test data
   srcs = [
@@ -19,13 +19,13 @@ python3Packages.buildPythonApplication rec {
       owner = "MultiQC";
       repo = "MultiQC";
       tag = "v${version}";
-      hash = "sha256-MPAw6gG/3LzdskkDXOTDEM1NpG0sH9GvklYFQ1ZXWIs=";
+      hash = "sha256-rYZaecoVAO1RE44XCw60aVwvWhKcZ/RrG3WpVRcLbuA=";
     })
     (fetchFromGitHub {
       owner = "MultiQC";
       repo = "test-data";
-      rev = "67435083a8bfa228dca3dda7d835facef15fc2c7";
-      hash = "sha256-oYmPIJSy6dOKPcMr3B4foGoWcerA29x0XeGoU4dSYsA=";
+      rev = "d775b73c106d48726653f2fd02e473b7acbd93d8";
+      hash = "sha256-uxBpMx22gWJmnbF9tVuVIdYdiqUh7n51swzu5hnfZQ0=";
       name = "test-data";
     })
   ];
@@ -53,6 +53,8 @@ python3Packages.buildPythonApplication rec {
     pydantic
     typeguard
     tqdm
+    python-dotenv
+    jsonschema
   ];
 
   optional-dependencies = {
