From: =?utf-8?q?V=C3=ADctor_Mart=C3=ADnez?= <knoopx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixos/ollama: add missing nvidia device group name (#331125)
Date: Wed, 31 Jul 2024 14:22:25 +0000
Message-ID: <331306.patch.bbb542ea66ad@nixpkgs.nixlore.dev>
In-Reply-To: <331306@nixpkgs.nixlore.dev>
References: <331306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331306/commits/bbb542ea66ada974b20b6234f821f7f0aea2d3e5
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #331069
---
 nixos/modules/services/misc/ollama.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 06c4869ec7bb..f8dbfe9c5692 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -215,6 +215,7 @@ in
             # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
             "char-nvidiactl"
             "char-nvidia-caps"
+            "char-nvidia-frontend"
             "char-nvidia-uvm"
             # ROCm
             "char-drm"
