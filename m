From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microsoft-edge: Mirror google-chrome derivation
Date: Mon, 21 Oct 2024 08:45:16 +0000
Message-ID: <347836.rc1808351795@nixpkgs.nixlore.dev>
In-Reply-To: <347836.rc1807076041@nixpkgs.nixlore.dev>
References: <347836@nixpkgs.nixlore.dev> <347836.rc1807076041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347836#discussion_r1808351795
X-GitHub-Login: rhysmdnz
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

I in principle agree with this.  In this case these comments come directly from https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix
and the deps are the bit I'm keen to keep as insyncish as possible.
