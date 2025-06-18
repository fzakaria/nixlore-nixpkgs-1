From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyroscope: init at 1.13.4
Date: Wed, 18 Jun 2025 03:36:41 +0000
Message-ID: <417723.rc2153569359@nixpkgs.nixlore.dev>
In-Reply-To: <417723.rc2153542034@nixpkgs.nixlore.dev>
References: <417723@nixpkgs.nixlore.dev> <417723.rc2153542034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417723#discussion_r2153569359
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Revision=${finalAttrs.src.rev}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.BuildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Continuous Profiling Platform. Debug performance issues down to a single line of code";

for what it's worth, "Debug performance issues [..]" is what Grafana has as the repo description upstream (even if it isn't phrased the way I would say it, myself).
