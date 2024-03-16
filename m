From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Sat, 16 Mar 2024 16:24:30 +0000
Message-ID: <294793.rc1527196792@nixpkgs.nixlore.dev>
In-Reply-To: <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev> <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#discussion_r1527196792
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    docutils
> +    black
> +  ];
> +
> +  meta = with lib; {
> +    description = "A reactive notebook for Python — run reproducible experiments, execute as a script, deploy as an app, and version with git.";
> +    homepage = "https://github.com/marimo-team/marimo";
> +    license = licenses.asl20;

```suggestion
    license = licenses.asl20;
    mainProgram = "marimo";
```
If an app has an obvious "main executable" then it should be named in `meta.mainProgram`
