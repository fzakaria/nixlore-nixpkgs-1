From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-pass: init at 0-unstable-2020-02-28
Date: Mon, 22 Jul 2024 09:01:50 +0000
Message-ID: <328670.rc1686216839@nixpkgs.nixlore.dev>
In-Reply-To: <328670.rc1685921358@nixpkgs.nixlore.dev>
References: <328670@nixpkgs.nixlore.dev> <328670.rc1685921358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328670#discussion_r1686216839
X-GitHub-Login: JaviMerino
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

Done ✔️
