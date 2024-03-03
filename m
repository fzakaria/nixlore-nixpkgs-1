From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 06:52:03 +0000
Message-ID: <292888.rc1510196828@nixpkgs.nixlore.dev>
In-Reply-To: <292888.rc1510160745@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.rc1510160745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510196828
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  };
> +
> +  unpackGog = stdenv.mkDerivation {
> +    name = "ut1999-gog";
> +    version = "2.0.0.5";
> +
> +    src = requireFile rec {
> +      name = "setup_ut_goty_2.0.0.5.exe";  # FIXME: use official name

@Atemu , initially I had a hardcoded name that was not the same as the vanilla one from GOG. I've fixed it before but forgot to remove the `FIXME`.
