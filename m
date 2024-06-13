From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Thu, 13 Jun 2024 06:35:05 +0000
Message-ID: <316901.rc1637628319@nixpkgs.nixlore.dev>
In-Reply-To: <316901.rc1637374081@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.rc1637374081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1637628319
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools-generate
> +    python3.pkgs.setuptools-scm
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

> It's better to use `dependencies` to conform `pyproject.toml`.

Thanks for the suggestion, I'm not used yet to these new attributes. Also switched `nativeBuildInputs` to `build-system`.
