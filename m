From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kleiner-brauhelfer-2: init at 2.6.2-unstable-2024-12-08
Date: Thu, 27 Mar 2025 00:47:07 +0000
Message-ID: <392432.rc2015186778@nixpkgs.nixlore.dev>
In-Reply-To: <392432.patch.d8505aac4d27@nixpkgs.nixlore.dev>
References: <392432@nixpkgs.nixlore.dev> <392432.patch.d8505aac4d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392432#discussion_r2015186778
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Brewing software for home brewers to create and manage beer batches";
> +    homepage = "https://kleiner-brauhelfer.de";
> +    changelog = "https://github.com/kleiner-brauhelfer/kleiner-brauhelfer-2/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/kleiner-brauhelfer/kleiner-brauhelfer-2/blob/${src.rev}/CHANGELOG.md";
```
