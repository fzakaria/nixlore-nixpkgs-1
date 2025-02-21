From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.cowboy: init at 0-unstable-2021-05-11
Date: Fri, 21 Feb 2025 19:22:21 +0000
Message-ID: <367741.rc1966053837@nixpkgs.nixlore.dev>
In-Reply-To: <367741.patch.fa58f0c5fc23@nixpkgs.nixlore.dev>
References: <367741@nixpkgs.nixlore.dev> <367741.patch.fa58f0c5fc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367741#discussion_r1966053837
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -173,6 +173,27 @@ in rec {
>      };
>    };
>  
> +  cowboy = mkTmuxPlugin {
> +    pluginName = "cowboy";
> +    version = "0-unstable-2021-05-11";
> +    src = pkgs.fetchFromGitHub {

```suggestion
    src = fetchFromGitHub {
```
