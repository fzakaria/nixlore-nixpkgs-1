From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Fri, 18 Apr 2025 22:33:54 +0000
Message-ID: <388855.rc2051194468@nixpkgs.nixlore.dev>
In-Reply-To: <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2051194468
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
> @@ -2,43 +2,84 @@
> [...]
>    ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Tool that aims at generating automatically execution trace from HPC programs";
> -    license = licenses.cecill-b;
> -    maintainers = [ ];
> +    homepage = "https://eztrace.gitlab.io/eztrace/index.html";

```suggestion
    homepage = "https://eztrace.gitlab.io/eztrace/index.html";
    downloadPage = "https://gitlab.com/eztrace/eztrace/";
```
