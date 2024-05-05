From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dumb-init: fix missing platforms
Date: Sun, 05 May 2024 22:40:23 +0000
Message-ID: <308923.rc1590434920@nixpkgs.nixlore.dev>
In-Reply-To: <308923.patch.5fc612c7e3ee@nixpkgs.nixlore.dev>
References: <308923@nixpkgs.nixlore.dev> <308923.patch.5fc612c7e3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308923#discussion_r1590434920
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/dumb-init/default.nix b/pkgs/applications/virtualization/dumb-init/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Yelp/dumb-init";
>      license = licenses.mit;
>      maintainers = [ ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
