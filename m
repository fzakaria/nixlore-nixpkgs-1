From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/admin/awscli2/default.nix
Date: Thu, 23 Nov 2023 02:03:53 +0000
Message-ID: <269351.patch.97009a23ebfc@nixpkgs.nixlore.dev>
In-Reply-To: <269351@nixpkgs.nixlore.dev>
References: <269351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269351/commits/97009a23ebfc23f380216c7076fe7aa6804b2782
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: André Vitor de Lima Matos <andre.vmatos@gmail.com>
(cherry picked from commit 50de31f869fc2a06bb953eb3b5202685939857a3)
---
 pkgs/tools/admin/awscli2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index bc9db9b0282e..5582f63ffc0c 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -26,7 +26,7 @@ let
           setuptools
         ];
         src = prev.src.override {
-          version = "1.26.18";
+          inherit version;
           hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
         };
       });
