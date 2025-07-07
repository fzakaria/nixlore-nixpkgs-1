From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-reader: init at 0-unstable-2025-08-29
Date: Mon, 07 Jul 2025 20:12:13 +0000
Message-ID: <418857.rc2190935927@nixpkgs.nixlore.dev>
In-Reply-To: <418857.rc2161009728@nixpkgs.nixlore.dev>
References: <418857@nixpkgs.nixlore.dev> <418857.rc2161009728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418857#discussion_r2190935927
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  libcosmicAppHook,
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "cosmic-reader";
> +  version = "0-unstable-2025-01-14";

It is not worth it IMO. See https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2148262565
