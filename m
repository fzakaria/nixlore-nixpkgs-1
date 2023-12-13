From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:35:49 +0000
Message-ID: <272954.rc1425089560@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425089560
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -418,26 +416,26 @@ in rec {
> [...]
> +      sha256 = "062qwxi46j7mjkk7d0mijx3rn4aznx5md7arw45ncaqpywwpzi5y";
>      };
>    };
>  
>    open = mkTmuxPlugin {
>      pluginName = "open";
> -    version = "unstable-2019-12-02";
> +    version = "unstable-2022-08-22";

https://github.com/tmux-plugins/tmux-open/tags

```suggestion
    version = "3.0.0-unstable-2022-08-22";
```
