From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 07:55:01 +0000
Message-ID: <341856.rc1760689500@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760071153@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760071153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760689500
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  libXi,
> +  libXrandr,
> +  libICE,
> +  libSM,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {

Yes, this should not have a positive impact on eval speed?
