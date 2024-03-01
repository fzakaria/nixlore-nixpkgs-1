From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifywm: ensure all files are propagated
Date: Fri, 01 Mar 2024 13:07:27 +0000
Message-ID: <261501.rc1508962165@nixpkgs.nixlore.dev>
In-Reply-To: <261501.patch.2b7b9cd91652@nixpkgs.nixlore.dev>
References: <261501@nixpkgs.nixlore.dev> <261501.patch.2b7b9cd91652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261501#discussion_r1508962165
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifywm/package.nix b/pkgs/by-name/sp/spotifywm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  libX11,
> +  lndir,
> +  makeBinaryWrapper,
> +  spotify,
> +}:
> +stdenv.mkDerivation {
> +  pname = "spotifywm";
> +  version = "unstable-2022-10-25";

```suggestion
  version = "0-unstable-2022-10-25";
```
