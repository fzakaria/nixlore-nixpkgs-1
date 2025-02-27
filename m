From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromaprint: modernize derivation
Date: Thu, 27 Feb 2025 22:16:55 +0000
Message-ID: <385652.rc1974411929@nixpkgs.nixlore.dev>
In-Reply-To: <385652.rc1974409311@nixpkgs.nixlore.dev>
References: <385652@nixpkgs.nixlore.dev> <385652.rc1974409311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385652#discussion_r1974411929
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
> @@ -1,22 +1,30 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/acoustid/chromaprint/releases/download/v${version}/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-oarY+juLGLeNN1Wzdn+v+au2ckLgG0eOyaZOGQ8zXhw=";
> +  src = fetchFromGitHub {
> +    owner = "acoustid";
> +    repo = finalAttrs.pname;
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-bFplHaqXYvGbl8E8b/HUNFO4X+B/HPZjGTmuVFPjS3g=";

Done
