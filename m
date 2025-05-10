From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Resolves #405846
Date: Sat, 10 May 2025 10:24:36 +0000
Message-ID: <405857.patch.1d483cbef1b6@nixpkgs.nixlore.dev>
In-Reply-To: <405857@nixpkgs.nixlore.dev>
References: <405857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405857/commits/1d483cbef1b6b9864df8699895693b11dcbd17cb
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 9fd876ec5869..d6de23fe4c40 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -223,6 +223,7 @@ in
             "char-nvidia-uvm"
             # ROCm
             "char-drm"
+            "char-fb"
             "char-kfd"
             # WSL (Windows Subsystem for Linux)
             "/dev/dxg"
