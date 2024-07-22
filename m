From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-pass: init at 0-unstable-2020-02-28
Date: Mon, 22 Jul 2024 03:33:26 +0000
Message-ID: <328670.rc1685921358@nixpkgs.nixlore.dev>
In-Reply-To: <328670.patch.d2d3b359ad23@nixpkgs.nixlore.dev>
References: <328670@nixpkgs.nixlore.dev> <328670.patch.d2d3b359ad23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328670#discussion_r1685921358
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -479,6 +479,35 @@ in rec {
>      };
>    };
>  
> +  pass = mkTmuxPlugin {
> +    pluginName = "pass";
> +    version = "unstable-2020-02-28";

I think you should prefix it with `0-unstable`
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
