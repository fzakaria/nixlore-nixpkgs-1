From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Thu, 02 May 2024 06:56:56 +0000
Message-ID: <307833.rc1587153850@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585951915@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585951915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1587153850
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  darwin,
> +  libX11,
> +  libXt,
> +  libGL,
> +  openimageio,
> +  imath,
> +  python3Packages,
> +  python3

Thank you for calling this out, @gador. I was not aware of the preference change through `nixfmt`, please discard my suggestion.
