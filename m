From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Tue, 10 Mar 2026 21:03:14 +0000
Message-ID: <363992.rc2914464444@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2914464444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +      (writeScriptBin "sips" ''
> +        #!${runtimeShell}
> +        echo >&2 "$@"
> +      '')
> +      (writeScriptBin "iconutil" ''
> +        #!${runtimeShell}
> +        echo >&2 "$@"
> +      '')

```suggestion
      cargo
      gitMinimal
      pkg-config
      python3
      rustPlatform.cargoCheckHook
      rustPlatform.cargoSetupHook
      (writeScriptBin "iconutil" ''
        #!${runtimeShell}
        echo >&2 "$@"
      '')
      (writeScriptBin "sips" ''
        #!${runtimeShell}
        echo >&2 "$@"
      '')
```

nit: cleanup (alphabetical order)
