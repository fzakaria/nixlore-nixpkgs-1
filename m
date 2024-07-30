From: =?utf-8?q?V=C3=ADctor_Mart=C3=ADnez?= <knoopx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add missing nvidia device #331069
Date: Tue, 30 Jul 2024 16:49:13 +0000
Message-ID: <331125.patch.7cf5c787b992@nixpkgs.nixlore.dev>
In-Reply-To: <331125@nixpkgs.nixlore.dev>
References: <331125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331125/commits/7cf5c787b99271fa1160177d90c8a4cc7a7bef22
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 06c4869ec7bb..58ad4a41ec6f 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -216,6 +216,7 @@ in
             "char-nvidiactl"
             "char-nvidia-caps"
             "char-nvidia-uvm"
+            "char-nvidia-frontend"
             # ROCm
             "char-drm"
             "char-kfd"
