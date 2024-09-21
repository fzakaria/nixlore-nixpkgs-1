From: "uimataso" <uimataso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmuxPlugins.extrakto: unstable-2021-04-04 -> 0-unstable-2024-08-25
Date: Sat, 21 Sep 2024 12:44:42 +0000
Message-ID: <338786.rc1769550645@nixpkgs.nixlore.dev>
In-Reply-To: <338786.rc1769523354@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev> <338786.rc1769523354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786#discussion_r1769550645
X-GitHub-Login: uimataso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -216,22 +216,23 @@ in rec {
>  
>    extrakto = mkTmuxPlugin {
>      pluginName = "extrakto";
> -    version = "unstable-2021-04-04";
> +    version = "0-unstable-2024-08-26";

I read [this doc](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning), and it say versioning must start with digit. I just follows the example under the third point.

On my page, GitHub say `Commits on Aug 26, 2024`, so maybe it is timezone  issue?
