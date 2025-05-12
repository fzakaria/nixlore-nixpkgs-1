From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Resolves #405846
Date: Mon, 12 May 2025 10:12:46 +0000
Message-ID: <406411.patch.fee1b14d1c06@nixpkgs.nixlore.dev>
In-Reply-To: <406411@nixpkgs.nixlore.dev>
References: <406411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406411/commits/fee1b14d1c062a9c07c6add983fb75fc314fa8b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d483cbef1b6b9864df8699895693b11dcbd17cb)
---
 nixos/modules/services/misc/ollama.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index f9d151927995..f1e9503cdaf0 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -223,6 +223,7 @@ in
             "char-nvidia-uvm"
             # ROCm
             "char-drm"
+            "char-fb"
             "char-kfd"
           ];
           DevicePolicy = "closed";
