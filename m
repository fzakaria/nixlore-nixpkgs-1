From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Sun, 09 Feb 2025 23:36:55 +0000
Message-ID: <374977.rc1948269131@nixpkgs.nixlore.dev>
In-Reply-To: <374977.patch.ab15e3b7e847@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.patch.ab15e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1948269131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://litestar.dev/";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
> +    description = "Production-ready, Light, Flexible and Extensible ASGI API framework";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    mainProgram = "litestar";
```
