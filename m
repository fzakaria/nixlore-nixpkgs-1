From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphosis: 1.3 -> 1.4.1
Date: Tue, 19 Nov 2024 16:14:19 +0000
Message-ID: <357233.rc1848657382@nixpkgs.nixlore.dev>
In-Reply-To: <357233.patch.66d5ae1b3ebb@nixpkgs.nixlore.dev>
References: <357233@nixpkgs.nixlore.dev> <357233.patch.66d5ae1b3ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357233#discussion_r1848657382
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphosis/package.nix b/pkgs/by-name/mo/morphosis/package.nix
> @@ -47,10 +55,14 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
>    meta = {
>      description = "Convert your documents";
>      homepage = "https://gitlab.gnome.org/Monster/morphosis";

```suggestion
    homepage = "https://gitlab.gnome.org/World/morphosis";
```

or alternatively

```suggestion
    inherit (src.meta) homepage;
```
