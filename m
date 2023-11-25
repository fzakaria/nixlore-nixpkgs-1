From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extest: init at 1.0.2
Date: Sat, 25 Nov 2023 14:00:00 +0000
Message-ID: <269881.rc1405023175@nixpkgs.nixlore.dev>
In-Reply-To: <269881@nixpkgs.nixlore.dev>
References: <269881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269881#discussion_r1405023175
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/extest/default.nix b/pkgs/games/extest/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "extest";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Supreeeme";
> +    repo = "extest";
> +    rev = version;
> +    sha256 = "sha256-N2QCTBZ2tDTq+rD40AcrLH3CG4fPBf7uiCKE25ob0Fc=";

```suggestion
    hash = "sha256-N2QCTBZ2tDTq+rD40AcrLH3CG4fPBf7uiCKE25ob0Fc=";
```
