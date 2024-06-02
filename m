From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Sun, 02 Jun 2024 21:25:54 +0000
Message-ID: <279560.rc1623655241@nixpkgs.nixlore.dev>
In-Reply-To: <279560.rc1623627097@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev> <279560.rc1623627097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#discussion_r1623655241
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +, makeWrapper
> +}:
> +
> +let
> +  pname = "muffon";
> +  version = "2.0.3";
> +  src = fetchurl {
> +    url = "https://github.com/staniel359/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";

Actually is there any good/reliable resources/documentation on where to reuse pname and where to type it out?

I see muffon/pname used in:
- src (where explicit is recommended)
- extraInstallCommands
- meta (changelog link and such)

With sources not using pname makes sense, and drupols comment only referred to sources as far as i can tell, but i do still wonder about the other two.
