From: "ioitiki" <ioitiki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Fri, 12 Jul 2024 04:44:01 +0000
Message-ID: <309662.c2224591248@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2224591248
X-GitHub-Login: ioitiki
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

this works for me but every time i open the editor it has to reinitialize and i see this:

 
![image](https://github.com/user-attachments/assets/c7bd7e6f-f0fe-4d4e-8915-a81a936ab924)


@vinicius507 is this the same for you?
