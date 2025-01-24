From: "Charlie Egan" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.llama-vim: init at 2025-01-24
Date: Fri, 24 Jan 2025 10:14:20 +0000
Message-ID: <376352.patch.f23503ac99b0@nixpkgs.nixlore.dev>
In-Reply-To: <376352@nixpkgs.nixlore.dev>
References: <376352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376352/commits/f23503ac99b0fc43684d4641d6e3ce0b7abb19e6
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1d08bc253c27..6cf9976d9c6f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6307,11 +6307,11 @@ final: prev:
     version = "2025-01-24";
     src = fetchFromGitHub {
       owner = "ggml-org";
-      repo = "llama.vim/";
+      repo = "llama.vim";
       rev = "81e6802ebd00f177a8db73d62c7eeaf14a30819a";
       sha256 = "0fcg0xmdjc9z25ssjmg9pl5q0vk1h1k65ipd4dfzxchvmfzirl5j";
     };
-    meta.homepage = "https://github.com/ggml-org/llama.vim";
+    meta.homepage = "https://github.com/ggml-org/llama.vim/";
   };
 
   llm-nvim = buildVimPlugin {
