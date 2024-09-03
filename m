From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] azure-cli-extensions.k8s-runtime: init at 1.0.3
Date: Tue, 03 Sep 2024 06:16:33 +0000
Message-ID: <339184.patch.68d645484e5f@nixpkgs.nixlore.dev>
In-Reply-To: <339184@nixpkgs.nixlore.dev>
References: <339184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339184/commits/68d645484e5f0db7d12fc541e01f3bd02b72f84e
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index a4a37cb65ebc..4a19f1bcc837 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -596,6 +596,13 @@
     sha256 = "41861d65b9d86e0b622986a4984ce7a611f87b92da578db8c0527ec74334f32c";
     description = "Microsoft Azure Command-Line Tools K8s-extension Extension";
   };
+  k8s-runtime = mkAzExtension rec {
+    pname = "k8s-runtime";
+    version = "1.0.3";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/k8s_runtime-${version}-py3-none-any.whl";
+    sha256 = "133dd153979c74d37aa25956ed8a9aa741c334929848cd67c26f268332759d40";
+    description = "Microsoft Azure Command-Line Tools K8sRuntime Extension";
+  };
   kusto = mkAzExtension rec {
     pname = "kusto";
     version = "0.5.0";
