From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spiel: init at 0.5.1
Date: Wed, 27 Nov 2024 22:15:57 +0000
Message-ID: <345350.rc1861296549@nixpkgs.nixlore.dev>
In-Reply-To: <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev> <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350#discussion_r1861296549
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    typer
> +    watchfiles
> +    pillow
> +    textualOverride
> +  ];
> +
> +  meta = with lib; {
> +    description = "Framework for building and presenting richly-styled presentations in a terminal using Python.";

```suggestion
    description = "Framework for building and presenting richly-styled presentations in a terminal using Python";
```
Description must not end with a period.
Also please add `homepage = "https://github.com/JoshKarpel/spiel"`.
