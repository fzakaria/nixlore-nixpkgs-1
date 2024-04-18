From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Thu, 18 Apr 2024 11:06:55 +0000
Message-ID: <304918.rc1570501448@nixpkgs.nixlore.dev>
In-Reply-To: <304918.r2008564191@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.r2008564191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1570501448
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +perlPackages.buildPerlPackage rec {
> +  pname = "cope";
> +  version = "unstable-2024-03-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "deftdawg";
> +    repo = pname;

```suggestion
    repo = "cope";
```
