From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gradio: mark with knownVulnerabilities CVE-2023-51449 & CVE-2024-0964
Date: Sat, 02 Mar 2024 19:08:08 +0000
Message-ID: <292852.patch.dca9a637e24f@nixpkgs.nixlore.dev>
In-Reply-To: <292852@nixpkgs.nixlore.dev>
References: <292852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292852/commits/dca9a637e24f5bfae3aa8cb9a49c4a1780ea9649
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 19474d8d9fbf..bf20bdeb0836 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -170,5 +170,9 @@ buildPythonPackage rec {
     description = "Python library for easily interacting with trained machine learning models";
     license = licenses.asl20;
     maintainers = with maintainers; [ pbsds ];
+    knownVulnerabilities = [
+      "CVE-2023-51449"
+      "CVE-2024-0964"
+    ];
   };
 }
