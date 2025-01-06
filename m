From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dracula: 2.3.0 -> 3.0.0
Date: Mon, 06 Jan 2025 02:27:13 +0000
Message-ID: <370703.rc1903502399@nixpkgs.nixlore.dev>
In-Reply-To: <370703.rc1903470779@nixpkgs.nixlore.dev>
References: <370703@nixpkgs.nixlore.dev> <370703.rc1903470779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370703#discussion_r1903502399
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -197,12 +197,12 @@ in rec {
>  
>    dracula = mkTmuxPlugin rec {
>      pluginName = "dracula";
> -    version = "2.3.0";
> +    version = "3.0.0";
>      src = fetchFromGitHub {
>        owner = "dracula";
>        repo = "tmux";

No other plugins in this file use tag
