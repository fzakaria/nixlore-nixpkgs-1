From: "Ughur Alakbarov" <ugur.alekperov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tabby: fix typo
Date: Thu, 21 Nov 2024 13:02:23 +0000
Message-ID: <357896.patch.9746c8b7ee20@nixpkgs.nixlore.dev>
In-Reply-To: <357896@nixpkgs.nixlore.dev>
References: <357896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357896/commits/9746c8b7ee20023204fe5d4a1ba4a0ecc94c0e99
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f21d3a0f07057bceb2816312233d3626493c3960)
---
 nixos/modules/services/misc/tabby.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index 8fabd10d90fa..f84ceccc424e 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -34,7 +34,7 @@ in
           If you want to utilize an existing model that you've already
           downloaded you'll need to move it into tabby's state directory which
           lives in `/var/lib/tabby`. Because the tabby.service is configured to
-          use a DyanmicUser the service will need to have been started at least
+          use a DynamicUser the service will need to have been started at least
           once before you can move the locally existing model into
           `/var/lib/tabby`. You can set the model to 'none' and tabby will
           startup and fail to download a model, but will have created the
