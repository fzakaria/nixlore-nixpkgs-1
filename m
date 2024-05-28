From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Tue, 28 May 2024 11:20:05 +0000
Message-ID: <279560.rc1617048266@nixpkgs.nixlore.dev>
In-Reply-To: <279560.patch.ae94be272036@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev> <279560.patch.ae94be272036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#discussion_r1617048266
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +let
> +  pname = "muffon";
> +  version = "2.0.2";
> +  src = fetchurl {
> +    url = "https://github.com/staniel359/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
> +    hash = "sha256-bJfnYX5ZCAJNSGP4WJcDpVKX7yAqFYC7sqDIGQWwkTM=";

```suggestion
    hash = "sha256-2eLe/xvdWcOcUSE0D+pMOcOYCfFVEyKO13LiaJiZgX0=";
```
