From: "Oliver Breitwieser" <oliver.breitwieser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: Add extension azure-devops
Date: Tue, 23 Apr 2024 22:43:21 +0000
Message-ID: <306408.patch.f104d62b274d@nixpkgs.nixlore.dev>
In-Reply-To: <306408@nixpkgs.nixlore.dev>
References: <306408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306408/commits/f104d62b274da7e5f9296b439fa50a012ecfc3f2
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/extensions-generated.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/admin/azure-cli/extensions-generated.nix b/pkgs/tools/admin/azure-cli/extensions-generated.nix
index 8e872e7bba25..e57cbb52935c 100644
--- a/pkgs/tools/admin/azure-cli/extensions-generated.nix
+++ b/pkgs/tools/admin/azure-cli/extensions-generated.nix
@@ -132,6 +132,13 @@
     sha256 = "1337a8bf90739df646231533801cce9050bad641c627382468c86af5f2f99d89";
     description = "Microsoft Azure Command-Line Tools AutomationClient Extension";
   };
+  azure-devops = mkAzExtension rec {
+    pname = "azure-devops";
+    version = "1.0.0";
+    url = "https://github.com/Azure/azure-devops-cli-extension/releases/download/20240206.1/azure_devops-${version}-py2.py3-none-any.whl";
+    sha256 = "658a2854d8c80f874f9382d421fa45abf6a38d00334737dda006f8dec64cf70a";
+    description = "Tools for managing Azure DevOps";
+  };
   azure-firewall = mkAzExtension rec {
     pname = "azure-firewall";
     version = "1.0.1";
