From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix corkscrew
Date: Tue, 12 Dec 2023 19:02:06 +0000
Message-ID: <273806.rc1424457175@nixpkgs.nixlore.dev>
In-Reply-To: <273806.patch.762d26ae8905@nixpkgs.nixlore.dev>
References: <273806@nixpkgs.nixlore.dev> <273806.patch.762d26ae8905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273806#discussion_r1424457175
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corkscrew/default.nix b/pkgs/tools/networking/corkscrew/default.nix
> @@ -1,23 +1,30 @@
> [...]
> -  src = fetchurl {
> -    url = "http://agroman.net/corkscrew/corkscrew-${version}.tar.gz";
> -    sha256 = "0d0fcbb41cba4a81c4ab494459472086f377f9edb78a2e2238ed19b58956b0be";
> +  src = fetchFromGitHub {
> +    owner = "bryanpkc";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "JiddvTbuOysenrVWGUEyKSzpCF1PJaYWQUdz3FuLCdw=";

```suggestion
    hash = "JiddvTbuOysenrVWGUEyKSzpCF1PJaYWQUdz3FuLCdw=";
```
