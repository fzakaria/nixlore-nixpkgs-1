From: "Bernd Schorgers" <me@bjw-s.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecm: Add meta.mainProgram
Date: Tue, 11 Jun 2024 11:37:32 +0000
Message-ID: <319043.patch.c8364d29eade@nixpkgs.nixlore.dev>
In-Reply-To: <319043@nixpkgs.nixlore.dev>
References: <319043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319043/commits/c8364d29eadefdad1ab092ee69b64214647c5ab2
X-GitHub-Login: bjw-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubecm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/kubecm/default.nix b/pkgs/applications/networking/cluster/kubecm/default.nix
index ffbb8a4cc83c..22863c3ac14f 100644
--- a/pkgs/applications/networking/cluster/kubecm/default.nix
+++ b/pkgs/applications/networking/cluster/kubecm/default.nix
@@ -21,5 +21,6 @@ buildGoModule rec {
     homepage = "https://github.com/sunny0826/kubecm/";
     license = licenses.asl20;
     maintainers = with maintainers; [ qjoly ];
+    mainProgram = "kubecm";
   };
 }
