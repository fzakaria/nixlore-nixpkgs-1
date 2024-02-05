From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Mon, 05 Feb 2024 14:59:14 +0000
Message-ID: <285338.rc1478389225@nixpkgs.nixlore.dev>
In-Reply-To: <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1478389225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-fNs/i8kjc3P6XvX5lvSvNLfhoetr0plNVG+KcRD/Otc=";
> +  };
> +in
> +python3Packages.buildPythonPackage {
> +  inherit pname version src;
> +
> +  # complains cryptically about wanting `--use-pep517`

Did you try pytestCheckHook?
