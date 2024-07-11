From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omekasy: init at 1.2.3
Date: Thu, 11 Jul 2024 12:40:58 +0000
Message-ID: <325744.rc1673945571@nixpkgs.nixlore.dev>
In-Reply-To: <325744.rc1673870542@nixpkgs.nixlore.dev>
References: <325744@nixpkgs.nixlore.dev> <325744.rc1673870542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325744#discussion_r1673945571
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omekasy/package.nix b/pkgs/by-name/om/omekasy/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ikanago";
> +    repo = "omekasy";
> +    rev = "v${version}";
> +    hash = "sha256-oPhO+gRWrwgABc+gGXnIC519F5XVvewUHo2y54RoE4U=";
> +  };
> +
> +  cargoSha256 = "sha256-6GjNn7FAcAihqNhPD18sUFe40ZQwXmFEQmoZNZL2trQ=";

I blame the build I stole from (lls) ^^.
