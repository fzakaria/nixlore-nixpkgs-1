From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glitchtip: 4.2.5 -> 4.2.10, refactor
Date: Fri, 18 Apr 2025 14:30:46 +0000
Message-ID: <398613.rc2050713320@nixpkgs.nixlore.dev>
In-Reply-To: <398613.patch.3481e1937ea6@nixpkgs.nixlore.dev>
References: <398613@nixpkgs.nixlore.dev> <398613.patch.3481e1937ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398613#discussion_r2050713320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symbolic/10.nix b/pkgs/development/python-modules/symbolic/10.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "getsentry";
> +    repo = "symbolic";
> +    tag = version;
> +    hash = "sha256-3u4MTzaMwryGpFowrAM/MJOmnU8M+Q1/0UtALJib+9A=";
> +    # for some reason the `py` directory in the tarball is empty, so we fetch the source via git instead

https://github.com/getsentry/symbolic/blob/master/.gitattributes#L3
