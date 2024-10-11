From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka: 7.0.0 -> 8.0.0
Date: Fri, 11 Oct 2024 15:11:13 +0000
Message-ID: <347878.rc1797097324@nixpkgs.nixlore.dev>
In-Reply-To: <347878.rc1796777692@nixpkgs.nixlore.dev>
References: <347878@nixpkgs.nixlore.dev> <347878.rc1796777692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347878#discussion_r1797097324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -1,22 +1,33 @@
> [...]
> +
> +  # nativeCheckInputs
>    xvfb-run,
> +
> +  # nativeInstallCheckInputs
> +  versionCheckHook,
> +
> +  # passthru

Sure, done.
