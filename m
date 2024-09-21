From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmuxPlugins.extrakto: unstable-2021-04-04 -> 0-unstable-2024-08-25
Date: Sat, 21 Sep 2024 09:46:40 +0000
Message-ID: <338786.rc1769523354@nixpkgs.nixlore.dev>
In-Reply-To: <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev> <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786#discussion_r1769523354
X-GitHub-Login: fnune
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

Nit: the commit is from Aug 25, so the version should be `unstable-2024-08-25` https://github.com/laktak/extrakto/commit/bf9e666f2a6a8172ebe99fff61b574ba740cffc2

Just curious: why `0-`?
