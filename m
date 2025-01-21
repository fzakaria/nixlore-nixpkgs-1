From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: 1.40.11 -> 1.41.7
Date: Tue, 21 Jan 2025 06:57:39 +0000
Message-ID: <375164.rc1923162273@nixpkgs.nixlore.dev>
In-Reply-To: <375164.patch.05041fa0504b@nixpkgs.nixlore.dev>
References: <375164@nixpkgs.nixlore.dev> <375164.patch.05041fa0504b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375164#discussion_r1923162273
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
> @@ -3,28 +3,32 @@
> [...]
> +  version = "1.41.7";
>  
>    src = fetchFromGitHub {
> -    owner = "slimtoolkit";
> -    repo = "slim";
> +    owner = "mintoolkit";
> +    repo = "mint";
>      rev = version;

```suggestion
    tag = version;
```
