From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trdsql: init at 1.1.0
Date: Fri, 31 Jan 2025 18:55:28 +0000
Message-ID: <378213.rc1937777612@nixpkgs.nixlore.dev>
In-Reply-To: <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
References: <378213@nixpkgs.nixlore.dev> <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378213#discussion_r1937777612
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trdsql/package.nix b/pkgs/by-name/tr/trdsql/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "noborus";
> +    repo = "trdsql";
> +    tag = "v${version}";
> +    hash = "sha256-MkjQAOIXnydEmOFnnYrvE2TF2I0GqSrSRUAjd+/hHwc=";
> +  };
> +
> +  vendorHash = "sha256-PoIa58vdDPYGL9mjEeudRYqPfvvr3W+fX5c+NgRIoLg=";
> +

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X github.com/noborus/trdsql.Version=${version}"
  ];

```
