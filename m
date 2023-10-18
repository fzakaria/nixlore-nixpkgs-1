From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Wed, 18 Oct 2023 12:36:20 +0000
Message-ID: <261138.rc1363809373@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1363809373
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    immer
> +    zug
> +  ];
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +  cmakeFlags = [
> +    "-Dlager_BUILD_TESTS=OFF"

Is there a specific reason to not build and run the tests? Usually we try to whenever possible, if it's not possible it should be documented with a comment somewhere in this derivation.
