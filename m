From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 10:32:49 +0000
Message-ID: <330917.r2215285008@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#pullrequestreview-2215285008
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, though I would like some config changes like the zen kernel does 

The config changes should be in-line with https://github.com/chaotic-cx/nyx/blob/main/pkgs/linux-cachyos/config-nix/cachyos.x86_64-linux.nix, this is identically similar to the main cachy config.

The threshold of the level of config changes, as in, how much is allowed can be assumed from https://github.com/NixOS/nixpkgs/blob/118dfd441342512a4d25339cac642c2b3d9ac175/pkgs/os-specific/linux/kernel/zen-kernels.nix#L41-L112

Without the config changes, most optimisations are not being applied.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
