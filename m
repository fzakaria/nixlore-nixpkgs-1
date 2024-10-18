From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microsoft-edge: Mirror google-chrome derivation
Date: Fri, 18 Oct 2024 22:47:22 +0000
Message-ID: <347836.rc1807076041@nixpkgs.nixlore.dev>
In-Reply-To: <347836.patch.a0dfcc7f1167@nixpkgs.nixlore.dev>
References: <347836@nixpkgs.nixlore.dev> <347836.patch.a0dfcc7f1167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347836#discussion_r1807076041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -0,0 +1,289 @@
> [...]
> +  icu,
> +  libopus,
> +  libpng,
> +  snappy,
> +  speechd-minimal,
> +  ## Gentoo
> +  bzip2,
> +  libcap,

We should add more useful comments than just copying other distros
