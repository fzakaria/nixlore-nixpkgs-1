From: "Caleb" <git@cb-tech.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wyoming/faster-whisper: add comment to help users
Date: Wed, 08 Nov 2023 01:58:21 +0000
Message-ID: <266167.patch.545ec9b50e32@nixpkgs.nixlore.dev>
In-Reply-To: <266167@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167/commits/545ec9b50e3225258f3655d4069ff735ad91a89c
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 nixos/modules/services/audio/wyoming/faster-whisper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
index 7dc02257492e..2d56acdc1b4c 100644
--- a/nixos/modules/services/audio/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/audio/wyoming/faster-whisper.nix
@@ -146,6 +146,7 @@ in
           CapabilityBoundingSet = "";
           DeviceAllow = if builtins.elem options.device [ "cuda" "auto" ] then [
             # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
+            # CUDA not working? Check DeviceAllow and PrivateDevices first!
             "/dev/nvidia0"
             "/dev/nvidia1"
             "/dev/nvidia2"
