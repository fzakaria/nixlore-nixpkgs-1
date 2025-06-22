From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: embed version string, modernize
Date: Sun, 22 Jun 2025 14:21:54 +0000
Message-ID: <418532.rc2160363839@nixpkgs.nixlore.dev>
In-Reply-To: <418532.patch.471a8bdcc216@nixpkgs.nixlore.dev>
References: <418532@nixpkgs.nixlore.dev> <418532.patch.471a8bdcc216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418532#discussion_r2160363839
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hut/package.nix b/pkgs/by-name/hu/hut/package.nix
> @@ -5,15 +5,15 @@
> [...]
>    version = "0.7.0";
>  
>    src = fetchFromSourcehut {
>      owner = "~xenrox";
>      repo = "hut";
> -    rev = "v${version}";
> -    sha256 = "sha256-pc6E3ORDmaMhoNe8GQeYZrxhe5ySQqsMPe/iUbclnGk=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
