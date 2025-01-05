From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 05 Jan 2025 12:54:03 +0000
Message-ID: <367695.c2571616950@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2571616950
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 367695`
> ### `x86_64-linux`
> ⏩ 34 packages marked as broken and skipped:
> 
> 
> ❌ 191 packages failed to build:
> 
> 
> ✅ 460 packages built:

If needed, you can also mark [`zluda`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/zl/zluda/package.nix) as broken... A new [version 4](https://vosen.github.io/ZLUDA/blog/zluda-update-q4-2024/) came out recently, but we would need a newer ROCm version to build it. And the version 3 should be build against ROCm 5, not 6 as per the current state of the package.
