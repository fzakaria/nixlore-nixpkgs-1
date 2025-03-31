From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmph: init at 2.0.2
Date: Mon, 31 Mar 2025 18:22:12 +0000
Message-ID: <394955.rc2021567022@nixpkgs.nixlore.dev>
In-Reply-To: <394955.patch.eed38c7f7458@nixpkgs.nixlore.dev>
References: <394955@nixpkgs.nixlore.dev> <394955.patch.eed38c7f7458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394955#discussion_r2021567022
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmph/package.nix b/pkgs/by-name/cm/cmph/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = "https://deac-ams.dl.sourceforge.net/project/cmph/v${finalAttrs.version}/cmph-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-Nl8egFZADUYPHue/r9vzfV7mx46PRyO/SzwIHIlzPx4=";
> +  };
> +
> +  meta = {
> +    description = "A free minimal perfect hash C library, providing several algorithms in the literature in a consistent, ease to use, API";
> +    homepage = "https://sourceforge.net/projects/cmph/";
> +    license = lib.licenses.gpl3;

Indeed, nice catch, fixed now.
