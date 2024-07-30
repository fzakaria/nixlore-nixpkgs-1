From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/ollama.nix
Date: Tue, 30 Jul 2024 16:49:14 +0000
Message-ID: <331125.patch.e2f49f68903a@nixpkgs.nixlore.dev>
In-Reply-To: <331125@nixpkgs.nixlore.dev>
References: <331125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331125/commits/e2f49f68903a75f3a0a2520c588038d7f9a17208
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 58ad4a41ec6f..f8dbfe9c5692 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -215,8 +215,8 @@ in
             # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
             "char-nvidiactl"
             "char-nvidia-caps"
-            "char-nvidia-uvm"
             "char-nvidia-frontend"
+            "char-nvidia-uvm"
             # ROCm
             "char-drm"
             "char-kfd"
