From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 12 Aug 2025 10:52:16 +0000
Message-ID: <418848.rc2269465218@nixpkgs.nixlore.dev>
In-Reply-To: <418848.rc2255286185@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.rc2255286185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2269465218
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  makeWrapper,
> +}:
> +
> +let
> +  yarn-berry = yarn-berry_4;
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {

It apparently does, it seems to build some kind of libusb bindings for node. The build fails without the C compiler
