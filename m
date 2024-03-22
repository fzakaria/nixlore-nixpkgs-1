From: "Piotr Kwiecinski" <piotr.kwiecinski@codemanufacture.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.plugins: add "Magento PhpStorm"
Date: Fri, 22 Mar 2024 15:31:51 +0000
Message-ID: <298081.patch.31eba5f4f028@nixpkgs.nixlore.dev>
In-Reply-To: <298081@nixpkgs.nixlore.dev>
References: <298081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298081/commits/31eba5f4f02868428f3ce01ab87b79b3eb2d6f80
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json           | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 00b2794a139f..ebe7530b9b2e 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -239,6 +239,17 @@
       },
       "name": "asciidoc"
     },
+    "8024": {
+      "compatible": [
+        "idea-ultimate",
+        "phpstorm"
+      ],
+      "builds": {
+        "233.14015.106": "https://plugins.jetbrains.com/files/8024/321215/com.magento.idea.magento2plugin-5.1.1.zip",
+        "233.14015.96": "https://plugins.jetbrains.com/files/8024/321215/com.magento.idea.magento2plugin-5.1.1.zip"
+      },
+      "name": "magento-phpstorm"
+    },
     "8182": {
       "compatible": [
         "clion",
@@ -678,6 +689,7 @@
     "https://plugins.jetbrains.com/files/7322/559299/python-ce-241.18034.55.zip": "sha256-e+MewymlNWzbut8eADe8jwqco921ULe83eLEGpDf1GY=",
     "https://plugins.jetbrains.com/files/7391/531687/asciidoctor-intellij-plugin-0.41.14.zip": "sha256-icVvR79Ut6RopPKqvUQf4ZHKg14LV8/KWUZfQh/BYV8=",
     "https://plugins.jetbrains.com/files/7391/561441/asciidoctor-intellij-plugin-0.42.2.zip": "sha256-oKczkLHAk2bJRNRgToVe0ySEJGF8+P4oWqQ33olwzWw=",
+    "https://plugins.jetbrains.com/files/8024/321215/com.magento.idea.magento2plugin-5.1.1.zip": "sha256-7jX+TTcfjjy9T5B8p4xeZa46Lb6Qziq5tfewUpJOWcE=",
     "https://plugins.jetbrains.com/files/8182/466854/intellij-rust-233.15445.zip": "sha256-+Lc/avYBLpyIV63DlbhAJtieHDv4HdggqdGFDw9iqN0=",
     "https://plugins.jetbrains.com/files/8554/535094/featuresTrainer-241.17011.14.zip": "sha256-p26GW1NyVI8OR1VypeWUFWW8qlwB+LtzrEoKyXBwiCw=",
     "https://plugins.jetbrains.com/files/8607/555059/NixIDEA-0.4.0.14.zip": "sha256-oP/tvAqzMSDLJ0Jah1eLJDZIm9WhOZas7lPWrvjWFMM=",
