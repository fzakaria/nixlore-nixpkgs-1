From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Thu, 07 Nov 2024 19:58:44 +0000
Message-ID: <353086.rc1833286819@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832644539@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832644539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1833286819
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-4w/1jWTdQ+Gezt3RARahonrR2YiMxCRcdfK9qbA4Tnc=";
> +  };
> +
> +  nativeBuildInputs = [

based on the terms this looks good.
Unfortunately I couldn't figure out by reading on different sites like the [the manual](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-buildInputs) what really the difference is.
I thing I've found "build-system" only in the pythonPackaging-context while nativeBuildInputs looks like something more general.
If anyone has time I would like to read why one is more preferable then the other (newbie speaking).
