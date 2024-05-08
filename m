From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroscope: init at 1.5.0
Date: Wed, 08 May 2024 01:27:40 +0000
Message-ID: <309859.rc1593272045@nixpkgs.nixlore.dev>
In-Reply-To: <309859.patch.23375be5621f@nixpkgs.nixlore.dev>
References: <309859@nixpkgs.nixlore.dev> <309859.patch.23375be5621f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309859#discussion_r1593272045
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Branch=${src.rev}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Version=${version}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.Revision=${src.rev}"
> +    "-X=github.com/grafana/pyroscope/pkg/util/build.BuildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  meta = with lib; {
> +    description = "";

```suggestion
    description = "An open source continuous profiling platform";
```
