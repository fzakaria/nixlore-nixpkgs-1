From: "jrunestone" <jrunestone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Wed, 28 Aug 2024 19:41:15 +0000
Message-ID: <309662.c2316118392@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2316118392
X-GitHub-Login: jrunestone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm executing Zed in a FHS environment using:
> 
> ```nix
> {pkgs, ...}: let
>   zed-fhs = pkgs.buildFHSUserEnv {
>     name = "zed";
>     targetPkgs = pkgs:
>       with pkgs; [
>         zed-editor
>       ];
>     runScript = "zed";
>   };
> in {
>   home.packages = [zed-fhs];
> };
> ```
> 
> And it works quite well. The only problem is that it does not show up in the desktop entries.

(https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2155122284)

@Mastermindaxe this works perfectly for me, using that in my nix config and running `zed` as usual.
