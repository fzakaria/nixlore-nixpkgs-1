From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tilish: unstable-2020-08-12 -> unstable-2023-09-20
Date: Fri, 03 Nov 2023 16:56:07 +0000
Message-ID: <265268.rc1381980163@nixpkgs.nixlore.dev>
In-Reply-To: <265268.patch.00c5e32a8576@nixpkgs.nixlore.dev>
References: <265268@nixpkgs.nixlore.dev> <265268.patch.00c5e32a8576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265268#discussion_r1381980163
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -580,12 +580,12 @@ in rec {
>  
>    tilish = mkTmuxPlugin {
>      pluginName = "tilish";
> -    version = "2020-08-12";
> +    version = "2023-09-20";

```suggestion
    version = "unstable-2023-09-20";
```
