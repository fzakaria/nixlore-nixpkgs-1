From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-argos: init at version 1.15.0
Date: Sat, 02 Nov 2024 14:19:04 +0000
Message-ID: <273471.rc1826577750@nixpkgs.nixlore.dev>
In-Reply-To: <273471.rc1826533696@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev> <273471.rc1826533696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471#discussion_r1826577750
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/argos.nix b/pkgs/applications/audio/mopidy/argos.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "orontee";
> +    repo = "argos";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1G4o5gltRpgn4hu8+xBhx8YMjUwbmFRevFfmweQMFLA=";
> +  };
> +  pyproject = true;

It seems to build fine without it :+1:
