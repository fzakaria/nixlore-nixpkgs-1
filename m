From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Sun, 11 Feb 2024 13:36:50 +0000
Message-ID: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is for tracking GPU pass through in K3s.

K3s [supports GPU pass through](https://docs.k3s.io/advanced?_highlight=gpu#nvidia-container-runtime-support) but not in NixOS K3s (last time I tried).

I don't know if it is a solved issue. I think it is not, but:
* there are notes on how to do GPU passthrough here:
  - https://wiki.nixos.org/wiki/K3s
    (Let me know if it works for you. I will test too. And leave my notes here.)

Last time I tried, I had issues with nix paths, ldcache in Nvidia driver. I got lost in the process. I will keep updating this issue until:
GPU pass through is:
- supported by NixOS K3s.
- properly documented
- integrated to NixOS K3s module. (Ideally GPU pass through should be a toggle.)

Other references:
* https://discourse.nixos.org/t/using-nvidia-container-runtime-with-containerd-on-nixos/27865/30
* https://github.com/NixOS/nixpkgs/pull/279235

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288037
