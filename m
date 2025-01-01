From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diodon: init at 1.13.0
Date: Wed, 01 Jan 2025 15:20:41 +0000
Message-ID: <369078.rc1900417305@nixpkgs.nixlore.dev>
In-Reply-To: <369078.patch.6d3e783d0136@nixpkgs.nixlore.dev>
References: <369078@nixpkgs.nixlore.dev> <369078.patch.6d3e783d0136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369078#discussion_r1900417305
X-GitHub-Login: Sigmanificient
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

Can you move it to `finalAttrs` pattern?
- #315337
