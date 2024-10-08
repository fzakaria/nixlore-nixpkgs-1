From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] azure-cli-extensions.durabletask: init at 1.0.0.b1
Date: Tue, 08 Oct 2024 06:54:29 +0000
Message-ID: <347241.patch.ae98dba2ab29@nixpkgs.nixlore.dev>
In-Reply-To: <347241@nixpkgs.nixlore.dev>
References: <347241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347241/commits/ae98dba2ab29111af7c7766c9c09ade19d6a7af8
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index c1236b154266..d15b8be0ca2c 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -386,6 +386,13 @@
     sha256 = "1c4bb8216e509c2f08fa75c45930ec377768326f30cb9ab125842aa9352c6e2e";
     description = "Microsoft Azure Command-Line Tools DnsResolverManagementClient Extension";
   };
+  durabletask = mkAzExtension rec {
+    pname = "durabletask";
+    version = "1.0.0b1";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/durabletask-${version}-py3-none-any.whl";
+    sha256 = "d7a929b294928df79d8312fbf6af72c5d928e304c4a7b37daf3ff772667dfb25";
+    description = "Microsoft Azure Command-Line Tools Durabletask Extension";
+  };
   dynatrace = mkAzExtension rec {
     pname = "dynatrace";
     version = "0.1.0";
