From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "vulkan-hdr-layer-kwin6: remove"
Date: Sat, 05 Jul 2025 18:57:02 +0000
Message-ID: <422770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422770
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#421268
Context: https://github.com/NixOS/nixpkgs/pull/421268#issuecomment-3022655352

> I think vulkan-hdr-layer-kwin6 is still required for HDR on NVIDIA drivers until NVIDIA implements it 
https://wiki.archlinux.org/title/HDR_monitor_support#Vulkan_HDR_WSI
https://forums.developer.nvidia.com/t/vulkan-extensions-needed-for-hdr-is-missing/334268
>
> _Originally posted by @chermnyx in https://github.com/NixOS/nixpkgs/issues/421268#issuecomment-3022655352_

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422770
base-commit: 633408747710ee65a6f145629dc261bd1404925d
