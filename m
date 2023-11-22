From: "Fernando Ayats" <ayatsfer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul-template: add meta.mainProgram
Date: Wed, 22 Nov 2023 19:35:37 +0000
Message-ID: <269265.patch.7f60317e21cb@nixpkgs.nixlore.dev>
In-Reply-To: <269265@nixpkgs.nixlore.dev>
References: <269265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269265/commits/7f60317e21cb72a6d450b37154693abda0640a1a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef1a9550bd0ca56456fdca538bfe81408e97ec37)
---
 pkgs/tools/system/consul-template/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/consul-template/default.nix b/pkgs/tools/system/consul-template/default.nix
index a6364ffb6b11..735c91b7a0f8 100644
--- a/pkgs/tools/system/consul-template/default.nix
+++ b/pkgs/tools/system/consul-template/default.nix
@@ -27,5 +27,6 @@ buildGoModule rec {
     platforms = platforms.linux ++ platforms.darwin;
     license = licenses.mpl20;
     maintainers = with maintainers; [ cpcloud pradeepchhetri ];
+    mainProgram = "consul-template";
   };
 }
