From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arandr: 0.1.10 -> 0.1.11
Date: Fri, 27 Oct 2023 10:32:34 +0000
Message-ID: <263632.rc1374378838@nixpkgs.nixlore.dev>
In-Reply-To: <263632.patch.690ae1f887dc@nixpkgs.nixlore.dev>
References: <263632@nixpkgs.nixlore.dev> <263632.patch.690ae1f887dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263632#discussion_r1374378838
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
> @@ -31,10 +31,10 @@ buildPythonApplication rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://christian.amsuess.com/tools/arandr/";
>      description = "A simple visual front end for XRandR";
> -    license = lib.licenses.gpl3;
> -    maintainers = [ lib.maintainers.domenkozar ];
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ domenkozar gepbird ];

```suggestion
    maintainers = with maintainers; [ gepbird ];
```
