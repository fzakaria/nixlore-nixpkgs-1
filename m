From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vimPlugins: update on 2023-11-30
Date: Thu, 30 Nov 2023 22:18:52 +0000
Message-ID: <271297.patch.7c6bac43bbee@nixpkgs.nixlore.dev>
In-Reply-To: <271297@nixpkgs.nixlore.dev>
References: <271297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271297/commits/7c6bac43bbeec8b33db3fc404064455ad981c460
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d08026a387fe..1131ef340572 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1997,6 +1997,18 @@ final: prev:
     meta.homepage = "https://github.com/neoclide/coc-neco/";
   };
 
+  coc-ruff = buildVimPlugin {
+    pname = "coc-ruff";
+    version = "2023-11-10";
+    src = fetchFromGitHub {
+      owner = "yaegassy";
+      repo = "coc-ruff";
+      rev = "c517f4ee80d2681586fe65aa6dc764cb3cd981c0";
+      sha256 = "08x6lgni06n9pyyw7gi9pvzhpi1gs2p2az89rpypqary8dhsarkh";
+    };
+    meta.homepage = "https://github.com/yaegassy/coc-ruff/";
+  };
+
   coc-svelte = buildVimPlugin {
     pname = "coc-svelte";
     version = "2023-10-08";
