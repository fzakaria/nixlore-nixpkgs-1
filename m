From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:24:38 +0000
Message-ID: <272954.rc1425075182@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425075182
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -474,34 +472,34 @@ in rec {
> [...]
> +      sha256 = "1gv5qdcy0xz3g397mzf2xi6v1q8wf8wzzf71dhmjg9k2dspshdwk";
>      };
>    };
>  
>    resurrect = mkTmuxPlugin {
>      pluginName = "resurrect";
> -    version = "unstable-2022-05-01";
> +    version = "unstable-2023-03-06";

https://github.com/tmux-plugins/tmux-resurrect/tags

```suggestion
    version = "4.0.0-unstable-2023-03-06";
```
