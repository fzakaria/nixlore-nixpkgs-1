From: "HuaHuaY" <HuaHuaY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Mon, 16 Jun 2025 06:48:56 +0000
Message-ID: <400317.c2975303587@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2975303587
X-GitHub-Login: HuaHuaY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@SamueleFacenda](https://github.com/SamueleFacenda), I updated my flake on Sunday to the latest NixOS unstable and I can build the plugin anymore.
> 
> ```
> error: output '/nix/store/r49qs4zfs8n2jqblmizmlxhw8bs0jyvk-phpstorm-with-plugins-2025.1.1' is not allowed to refer to the following paths:
>          /nix/store/8cwzzc20r4dnaz4ii9bp91w5v1g52biq-phpstorm-2025.1.1
> error: 1 dependencies of derivation '/nix/store/yc9m2dfrh6clm3lhxnjyfvwn5hdfvrh3-man-paths.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/l6rlgdcrzvgk20cqj3zajj9bcz48x3nw-phpstorm-with-plugins-2025.1.1_fish-completions.drv' failed to build
> ```
> 
> Do you get the same issue?

It seems to be another issue #417137.
