From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diodon: init at 1.13.0
Date: Thu, 02 Jan 2025 21:36:59 +0000
Message-ID: <369078.rc1901281563@nixpkgs.nixlore.dev>
In-Reply-To: <369078.rc1900417305@nixpkgs.nixlore.dev>
References: <369078@nixpkgs.nixlore.dev> <369078.rc1900417305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369078#discussion_r1901281563
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diodon/package.nix b/pkgs/by-name/di/diodon/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  xvfb-run,
> +  libayatana-appindicator,
> +  libpeas,
> +  libXtst,
> +  zeitgeist,
> +}:
> +
> +stdenv.mkDerivation rec {

Sure. I wasn't aware that issue had been settled, w.r.t. performance impacts and such.
