From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] station: 1.52.2 -> 3.3.0
Date: Thu, 22 May 2025 21:06:51 +0000
Message-ID: <408690.rc2103399762@nixpkgs.nixlore.dev>
In-Reply-To: <408690.patch.81705370cb59@nixpkgs.nixlore.dev>
References: <408690@nixpkgs.nixlore.dev> <408690.patch.81705370cb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408690#discussion_r2103399762
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/station/package.nix b/pkgs/by-name/st/station/package.nix
> @@ -1,43 +1,51 @@
>  {
> +  lib,
>    appimageTools,
>    fetchurl,
> -  lib,
> +  makeWrapper,
> +  nix-update-script,
> +  writeScript,

No longer used
```suggestion
```
