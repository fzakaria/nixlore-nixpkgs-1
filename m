From: "Peter Trotman" <petertrotman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add hash
Date: Thu, 14 Mar 2024 14:10:16 +0000
Message-ID: <295893.patch.eb37c9f9feec@nixpkgs.nixlore.dev>
In-Reply-To: <295893@nixpkgs.nixlore.dev>
References: <295893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295893/commits/eb37c9f9feec2df90023eb7ffe733b41dff63089
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8ea09f66d6ef..4609dd83a7c7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1524,7 +1524,7 @@ final: prev:
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
       rev = "055d7bb37d5c4038ce1e400656b6504602934ce7";
-      sha256 = "";
+      sha256 = "sha256-e16I51FbT0itLkyornd9RjShXmLxUzPrygFYVc66xoY=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
   };
