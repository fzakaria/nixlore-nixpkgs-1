From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngs: init at 0.2.16
Date: Fri, 10 Jan 2025 01:45:39 +0000
Message-ID: <345886.rc1909661612@nixpkgs.nixlore.dev>
In-Reply-To: <345886.rc1826138061@nixpkgs.nixlore.dev>
References: <345886@nixpkgs.nixlore.dev> <345886.rc1826138061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345886#discussion_r1909661612
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngs/package.nix b/pkgs/by-name/ng/ngs/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "ngs";
> +  inherit version src;
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [
> +    pkg-config

I mistaked it, fixed it.
