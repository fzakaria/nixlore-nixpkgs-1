From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Sat, 13 Jun 2026 18:58:26 +0000
Message-ID: <422160.rc3408439755@nixpkgs.nixlore.dev>
In-Reply-To: <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev> <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#discussion_r3408439755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    repo = "quarkdown";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rCHpsCjPJRAh4a6GSwLqTIhAShTMLdED2LeE+Jxd/1Y=";
> +  };
> +
> +  postPatch = ''
> +    # Skip downloadSass from and "download" it ourselves
> +    # (Due to https://github.com/EtienneMiret/sass-gradle-plugin)

```suggestion
    # Due to https://github.com/EtienneMiret/sass-gradle-plugin
```
