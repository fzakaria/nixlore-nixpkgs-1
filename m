From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Mon, 03 Jun 2024 06:12:00 +0000
Message-ID: <279560.rc1623830106@nixpkgs.nixlore.dev>
In-Reply-To: <279560.rc1623627097@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev> <279560.rc1623627097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#discussion_r1623830106
X-GitHub-Login: octodi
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

@LordGrimmauld Could you please suggest changes in the new commit
