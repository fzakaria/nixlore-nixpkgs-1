From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orgformat: init at 0-unstable-2024-10-23
Date: Mon, 31 Mar 2025 02:55:48 +0000
Message-ID: <394282.rc2020359186@nixpkgs.nixlore.dev>
In-Reply-To: <394282.patch.eaefd3571bf0@nixpkgs.nixlore.dev>
References: <394282@nixpkgs.nixlore.dev> <394282.patch.eaefd3571bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394282#discussion_r2020359186
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orgformat/default.nix b/pkgs/development/python-modules/orgformat/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "5346cc1a5fd670981e9b1d0bbd215eb5c79040d4";
> +    hash = "sha256-4MnA+OzmEGN3KzjsZVwBXASiYTg529cfghpuf4owYJ8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

maybe add a check with this file somehow? https://github.com/novoid/orgformat/blob/master/run_unit_tests.sh

Not blocking for me, though. Just an idea!
