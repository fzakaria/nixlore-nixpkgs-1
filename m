From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpb: init at 1.11.1
Date: Mon, 11 Nov 2024 13:59:04 +0000
Message-ID: <354821.rc1836715608@nixpkgs.nixlore.dev>
In-Reply-To: <354821.patch.fcb0131cc86c@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev> <354821.patch.fcb0131cc86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821#discussion_r1836715608
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-+2cMjZSGdfngtGoAeZRPRPBDvflTEIOWO8Se0W6jv9k=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    gfortran

```suggestion
    gfortran
    pkg-config
```
pkg-config is required to find some dependencies.
