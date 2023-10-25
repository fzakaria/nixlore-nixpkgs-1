From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.extrakto unstable-2021...->unstable-2023-10-21
Date: Wed, 25 Oct 2023 06:27:12 +0000
Message-ID: <262607.rc1371217314@nixpkgs.nixlore.dev>
In-Reply-To: <262607.patch.c7807b24ec54@nixpkgs.nixlore.dev>
References: <262607@nixpkgs.nixlore.dev> <262607.patch.c7807b24ec54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262607#discussion_r1371217314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -216,19 +216,19 @@ in rec {
>  
>    extrakto = mkTmuxPlugin {
>      pluginName = "extrakto";
> -    version = "unstable-2021-04-04";
> +    version = "unstable-2023-10-21";

```suggestion
    version = "unstable-2023-10-05";
```
This should always be the date of the commit.
