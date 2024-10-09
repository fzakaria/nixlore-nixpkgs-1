From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.moveline-nvim: mark darwin bad platforms
Date: Wed, 09 Oct 2024 03:43:37 +0000
Message-ID: <347398.patch.37d6ced6f991@nixpkgs.nixlore.dev>
In-Reply-To: <347398@nixpkgs.nixlore.dev>
References: <347398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347398/commits/37d6ced6f9914eb2f344694f19b910ecf71e309c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 175969fd573d..bb74c4a41733 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1414,6 +1414,10 @@ in
         homepage = "https://github.com/willothy/moveline.nvim";
         license = lib.licenses.mit;
         maintainers = with lib.maintainers; [ redxtech ];
+        badPlatforms = [
+          "aarch64-darwin"
+          "x86_64-darwin"
+        ];
       };
       nvimRequireCheck = "moveline";
     };
