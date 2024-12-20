From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sing-box 1.10.3 -> 1.10.5
Date: Fri, 20 Dec 2024 15:45:56 +0000
Message-ID: <366817.rc1894093687@nixpkgs.nixlore.dev>
In-Reply-To: <366817.patch.541f47ca64d8@nixpkgs.nixlore.dev>
References: <366817@nixpkgs.nixlore.dev> <366817.patch.541f47ca64d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366817#discussion_r1894093687
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -12,16 +12,16 @@
> [...]
> +  version = "1.10.4";
>  
>    src = fetchFromGitHub {
>      owner = "SagerNet";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-Xornyh9FT4ZqR0QjYMlgPhWEDFGb1DEPCngGpuix4A0=";
> +    hash = "sha256-Ly3qmj+zpEqnBewaa2VhhtwMh6kGgrDp+5hKTwnp/0w=";

```suggestion
    hash = "sha256-UnWkvE9vUkKSgfqQYm0a3w6Hbmc21DvNqYoxjqKrrt8=";
```

```
error: hash mismatch in fixed-output derivation '/nix/store/as9i63v6kgwwrxhgl6mgw568r5c6kcwp-source.drv':
         specified: sha256-Ly3qmj+zpEqnBewaa2VhhtwMh6kGgrDp+5hKTwnp/0w=
            got:    sha256-UnWkvE9vUkKSgfqQYm0a3w6Hbmc21DvNqYoxjqKrrt8=
```
