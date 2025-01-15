From: "Yugen" <134605846+i01011001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] added new plugin
Date: Wed, 15 Jan 2025 11:41:26 +0000
Message-ID: <374028.patch.e141d72a7778@nixpkgs.nixlore.dev>
In-Reply-To: <374028@nixpkgs.nixlore.dev>
References: <374028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374028/commits/e141d72a77783e0329b99b229e8c30f544c995d7
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added new plugin typr and its dependencies
---
 .../editors/vim/plugins/generated.nix         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 9c2898b48d53..dc4905e35c83 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13315,6 +13315,18 @@ final: prev:
     meta.homepage = "https://github.com/leafgarland/typescript-vim/";
   };
 
+	typr = buildVimPlugin {
+    pname = "typr";
+    version = "2025-01-15";
+		src = fetchFromGitHub {
+			owner = "nvzone";
+			repo = "typr";
+			rev = "main";
+			hash = "sha256-iVLxQeQqpqohCPZAE3SxReEo3KmWAo+xGAiJJnRBbUE=";
+		};
+    meta.homepage = "https://github.com/nvzone/typr";
+	};
+
   typst-conceal-vim = buildVimPlugin {
     pname = "typst-conceal.vim";
     version = "2023-10-13";
@@ -18886,6 +18898,18 @@ final: prev:
     meta.homepage = "https://github.com/Mofiqul/vscode.nvim/";
   };
 
+	volt = buildVimPlugin {
+    pname = "volt";
+    version = "2025-01-15";
+		src = fetchFromGitHub {
+			owner = "nvzone";
+			repo = "volt";
+			rev = "main";
+			hash = "sha256-2SO847Un74kNFGxARaebB+WCCgexnaJdjUkQLZ6ROQ8=";
+		};
+    meta.homepage = "https://github.com/nvzone/volt";
+	};
+
   wal-vim = buildVimPlugin {
     pname = "wal.vim";
     version = "2020-11-08";
