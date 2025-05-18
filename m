From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.CopilotChat-nvim: add tiktoken dependency
Date: Sun, 18 May 2025 19:10:45 +0000
Message-ID: <408473.patch.72cf872dca5f@nixpkgs.nixlore.dev>
In-Reply-To: <408473@nixpkgs.nixlore.dev>
References: <408473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408473/commits/72cf872dca5f1b016a1610183abe10aabf621a54
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 486a6d1e56d7..184a201c748e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -808,6 +808,7 @@ in
       copilot-lua
       plenary-nvim
     ];
+    buildInputs = [ luaPackages.tiktoken_core ];
   };
 
   copilot-cmp = super.copilot-cmp.overrideAttrs {
