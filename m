From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Thu, 27 Mar 2025 00:58:59 +0000
Message-ID: <391455.rc2015197136@nixpkgs.nixlore.dev>
In-Reply-To: <391455.rc2015169496@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.rc2015169496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2015197136
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vpkedit";
> +  version = "4.4.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/craftablescience/ppa/raw/refs/heads/main/debian/package-VPKEdit_${finalAttrs.version}_amd64.deb";
> +    hash = "sha256-Fs8h/teSdI2kQzA8xcLDGIFhbq8RC7Z5KOKaA+78Plc=";
> +  };

I have not, the project doesn't have documentation on building from source. I could probably piece it together but I'd need some time.
