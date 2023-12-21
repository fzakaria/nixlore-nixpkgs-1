From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Thu, 21 Dec 2023 13:19:00 +0000
Message-ID: <275243.rc1434069424@nixpkgs.nixlore.dev>
In-Reply-To: <275243.patch.8ea126a4c4d1@nixpkgs.nixlore.dev>
References: <275243@nixpkgs.nixlore.dev> <275243.patch.8ea126a4c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275243#discussion_r1434069424
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    importlib-metadata
> +    toml
> +    typer
> +  ];
> +
> +  meta = with lib; {
> +    description = "A utility to maintain boilerplate separated from a intentionally written code";
> +    homepage = "https://github.com/cruft/cruft";

```suggestion
    changelog = "https://github.com/cruft/cruft/blob/${version}/CHANGELOG.md";
    homepage = "https://cruft.github.io/cruft/";
```
