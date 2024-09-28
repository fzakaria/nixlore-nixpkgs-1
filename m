From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:23:15 +0000
Message-ID: <345171.rc1779749746@nixpkgs.nixlore.dev>
In-Reply-To: <345171.rc1779748431@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.rc1779748431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779749746
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -345,10 +346,11 @@ stdenv.mkDerivation (finalAttrs: {
>        flex
>        pandoc
>        pkg-config
> +      python3.pkgs.setuptools

It's fine, yeah.
