From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mindustry: fix build on non x86 device
Date: Tue, 12 Nov 2024 06:17:11 +0000
Message-ID: <355174.rc1837536382@nixpkgs.nixlore.dev>
In-Reply-To: <355174.rc1837498313@nixpkgs.nixlore.dev>
References: <355174@nixpkgs.nixlore.dev> <355174.rc1837498313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355174#discussion_r1837536382
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -0,0 +1,276 @@
> [...]
> +in
> +assert lib.assertMsg (
> +  enableClient || enableServer
> +) "mindustry: at least one of 'enableClient' and 'enableServer' must be true";
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  unpackPhase = ''

It's not from me. I only run nixfmt.
