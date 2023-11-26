From: "Chad Catlett" <chad@catlett.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: add back to all-packages
Date: Sun, 26 Nov 2023 19:30:40 +0000
Message-ID: <270240.patch.30a8d37e7a40@nixpkgs.nixlore.dev>
In-Reply-To: <270240@nixpkgs.nixlore.dev>
References: <270240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270240/commits/30a8d37e7a407d231b7760cae9b86cc06b731cea
X-GitHub-Login: chadcatlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3e5a64dc013..63be84b1fa59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11540,6 +11540,8 @@ with pkgs;
 
   oh-my-posh = callPackage ../development/tools/oh-my-posh { };
 
+  oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
+
   ola = callPackage ../applications/misc/ola {
     protobuf = protobuf_21;
   };
