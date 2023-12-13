From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:39:38 +0000
Message-ID: <272954.rc1425094098@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425094098
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -684,12 +682,12 @@ in rec {
>    vim-tmux-navigator = mkTmuxPlugin {
>      pluginName = "vim-tmux-navigator";
>      rtpFilePath = "vim-tmux-navigator.tmux";
> -    version = "unstable-2022-08-21";
> +    version = "unstable-2023-09-16";

https://github.com/christoomey/vim-tmux-navigator/tags

```suggestion
    version = "1.0-unstable-2023-09-16";
```
