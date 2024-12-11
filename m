From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 23:34:21 +0000
Message-ID: <364360.rc1881159682@nixpkgs.nixlore.dev>
In-Reply-To: <364360.patch.64b5ea8e481a@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.patch.64b5ea8e481a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881159682
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/danihek/hellwal";
> +    description = "Fast, extensible color palette generator";
> +    longDescription = ''
> +      Pywal-like color palette generator, but faster and in C.
> +    '';
> +    license = lib.licenses.mit;

Forgot to mention: add `meta.platforms`
