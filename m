From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:25:41 +0000
Message-ID: <328849.rc1724162848@nixpkgs.nixlore.dev>
In-Reply-To: <328849.rc1724150568@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.rc1724150568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724162848
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/date/package.nix b/pkgs/by-name/da/date/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "date";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-ZSjeJKAcT7mPym/4ViDvIR9nFMQEBCSUtPEuMO27Z+I=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {

This has now been resolved. I cannot resolve my own reviews on other peoples' PRs.
