From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-report-converter: init at 0.6.5
Date: Mon, 01 Jan 2024 02:06:00 +0000
Message-ID: <277524.rc1438949668@nixpkgs.nixlore.dev>
In-Reply-To: <277524.rc1438938685@nixpkgs.nixlore.dev>
References: <277524@nixpkgs.nixlore.dev> <277524.rc1438938685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277524#discussion_r1438949668
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "tierpod";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-4rAQhZmqYldilCKomBfuyqS0vcUg5yS4nqp84XSjam4=";
> +  };
> +

![image](https://github.com/NixOS/nixpkgs/assets/80165193/9c26f381-3bbc-48cb-b99d-cd74b3a236c7)

the version string here is missing some go packages like for example: `pkgs/tools/networking/containerlab/default.nix` are adding this using ldflags.
