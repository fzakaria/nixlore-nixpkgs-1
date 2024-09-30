From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spiel: init at 0.5.1
Date: Mon, 30 Sep 2024 00:49:27 +0000
Message-ID: <345350.rc1780265820@nixpkgs.nixlore.dev>
In-Reply-To: <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev> <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350#discussion_r1780265820
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    textual
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [ "textual" ];
> +
> +  meta = with lib; {
> +    description = "Spiel is a framework for building and presenting richly-styled presentations in your terminal using Python.";

```suggestion
    description = "Framework for building and presenting richly-styled presentations in a terminal using Python";
```
