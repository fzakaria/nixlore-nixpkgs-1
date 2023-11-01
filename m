From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Wed, 01 Nov 2023 08:45:36 +0000
Message-ID: <264729.rc1378530269@nixpkgs.nixlore.dev>
In-Reply-To: <264729.r1707790045@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.r1707790045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1378530269
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotbot/default.nix b/pkgs/development/python-modules/dotbot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # TODO fetch from pypi once https://github.com/anishathalye/dotbot/issues/350
> +  # is fixed
> +  src = fetchFromGitHub {
> +    owner = "anishathalye";
> +    repo = "dotbot";
> +    rev = "v${version}";
> +    sha256 = "sha256-Gy+LVGG/BAqXoM6GDuKBkGKxxAkmoYtBRA33y/ihdRE=";

```suggestion
    hash = "sha256-Gy+LVGG/BAqXoM6GDuKBkGKxxAkmoYtBRA33y/ihdRE=";
```
We use `hash` instead of `sha256`.
https://nixos.org/manual/nixpkgs/stable/#fetchurl
