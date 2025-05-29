From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 29 May 2025 21:47:31 +0000
Message-ID: <398813.rc2114800386@nixpkgs.nixlore.dev>
In-Reply-To: <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2114800386
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  buildFeatures = [
> +    "aws_lambda"
> +    "windivert"
> +  ];
> +
> +  checkFlags = [
> +    # Wrong test

This is an unusual reason to disable tests, but it makes sense considering upstream doesn't even compile their tests.
