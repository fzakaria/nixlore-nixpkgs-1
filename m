From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] decent-sampler: 1.10.0 -> 1.12.1
Date: Sun, 27 Oct 2024 14:47:55 +0000
Message-ID: <350026.rc1818116631@nixpkgs.nixlore.dev>
In-Reply-To: <350026.patch.ccffb45baea9@nixpkgs.nixlore.dev>
References: <350026@nixpkgs.nixlore.dev> <350026.patch.ccffb45baea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350026#discussion_r1818116631
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -1,32 +1,36 @@
> [...]
>    pname = "decent-sampler";
> -  version = "1.10.0";
> +  version = "1.11.19";
>  
>    icon = fetchurl {
> -    url = "https://archive.org/download/ds-256/DS256.png";
> -    hash = "sha256-SV8zY5QJ6uRSrLuGTmT1zwGoIIXCV9GD2ZNiqK+i1Bc=";
> +    url = "https://www.decentsamples.com/favicon.ico";

Isn't this quite low resolution?
