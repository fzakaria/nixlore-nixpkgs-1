From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.7.0 -> 9.9.1
Date: Fri, 30 Aug 2024 08:56:24 +0000
Message-ID: <337888.rc1738246105@nixpkgs.nixlore.dev>
In-Reply-To: <337888.patch.02f6fcb0398d@nixpkgs.nixlore.dev>
References: <337888@nixpkgs.nixlore.dev> <337888.patch.02f6fcb0398d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337888#discussion_r1738246105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  npmDepsHash = "sha256-/E1JUsbPyHzWJ4kuNRg/blYRaAdATYbk+jnJFJyzHLE=";
> +
> +  dontNpmBuild = true;
> +  dontNpmPrune = true;
> +
> +  meta = {
> +    description = " Find and fix problems in your JavaScript code";

```suggestion
    description = "Find and fix problems in your JavaScript code";
```
