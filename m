From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.15.1 -> 0.17.0
Date: Sun, 26 May 2024 05:50:44 +0000
Message-ID: <314728.rc1615029092@nixpkgs.nixlore.dev>
In-Reply-To: <314728.patch.afc31073a3bb@nixpkgs.nixlore.dev>
References: <314728@nixpkgs.nixlore.dev> <314728.patch.afc31073a3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314728#discussion_r1615029092
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,114 @@
> [...]
> -  inherit (xonsh-unwrapped.passthru) python;
>  
> -  pythonEnv = python.withPackages (ps: [
> -    (ps.toPythonModule xonsh-unwrapped)
> -  ] ++ extraPackages ps);
> +  argset = {
> +    pname = "xonsh";
> +    version = "unstable-2024-05-25";

```suggestion
    version = "0.16.0-unstable-2024-05-25";
```
