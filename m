From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drum-machine: init at 1.0.0
Date: Sun, 16 Feb 2025 18:17:07 +0000
Message-ID: <382492.rc1957383775@nixpkgs.nixlore.dev>
In-Reply-To: <382492.patch.c8f8c0917ffa@nixpkgs.nixlore.dev>
References: <382492@nixpkgs.nixlore.dev> <382492.patch.c8f8c0917ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382492#discussion_r1957383775
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
> +  # is skipped by `buildPythonApplication`
> +  # https://github.com/NixOS/nixpkgs/blob/9d4343b7b27a3e6f08fc22ead568233ff24bbbde/pkgs/development/interpreters/python/mk-python-derivation.nix#L296
> +  postInstallCheck = ''
> +    mesonCheckPhase
> +  '';
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
