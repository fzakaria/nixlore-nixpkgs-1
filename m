From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldef: 0.17.20 -> 0.17.23
Date: Thu, 14 Nov 2024 00:05:23 +0000
Message-ID: <352019.rc1841343748@nixpkgs.nixlore.dev>
In-Reply-To: <352019.patch.7d31a0adba02@nixpkgs.nixlore.dev>
References: <352019@nixpkgs.nixlore.dev> <352019.patch.7d31a0adba02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352019#discussion_r1841343748
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
> @@ -2,29 +2,29 @@
>  
>  buildGoModule rec {
>    pname = "sqldef";
> -  version = "0.17.20";
> +  version = "0.17.23";
>  
>    src = fetchFromGitHub {
>      owner = "k0kubun";

```suggestion
    owner = "sqldef";
```

and please test this with `nix-build . -A sqldef.src --check`
