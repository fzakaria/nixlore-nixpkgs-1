From: "Peter Trotman" <petertrotman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add hash
Date: Thu, 14 Mar 2024 14:49:24 +0000
Message-ID: <295901.patch.f66e65f4153e@nixpkgs.nixlore.dev>
In-Reply-To: <295901@nixpkgs.nixlore.dev>
References: <295901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295901/commits/f66e65f4153ee2afd3c9f41ea92c6f9edc0e1cfd
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ab1a1c39fd33..f3d3c4040ecf 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10140,7 +10140,7 @@ final: prev:
       owner = "roobert";
       repo = "tailwindcss-colorizer-cmp.nvim";
       rev = "bc25c56083939f274edcfe395c6ff7de23b67c50";
-      sha256 = "";
+      sha256 = "sha256-4wt4J6pENX7QRG7N1GzE9L6pM5E88tnHbv4NQa5JqSI=";
     };
     meta.homepage = "https://github.com/roobert/tailwindcss-colorizer-cmp.nvim/";
   };
