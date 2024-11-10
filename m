From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos: add passthru.tests.version and updateScript
Date: Sun, 10 Nov 2024 14:49:43 +0000
Message-ID: <354982.rc1835713817@nixpkgs.nixlore.dev>
In-Reply-To: <354982.patch.8bc113158cd2@nixpkgs.nixlore.dev>
References: <354982@nixpkgs.nixlore.dev> <354982.patch.8bc113158cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354982#discussion_r1835713817
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
> @@ -17,6 +20,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      inherit version;
> +
> +      package = typos;
> +      command = ''
> +        typos --version
> +      '';

```suggestion
      command = "typos --version";
```
