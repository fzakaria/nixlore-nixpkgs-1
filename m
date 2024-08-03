From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-ucodegen: init at 0-unstable-2017-06-07
Date: Sat, 03 Aug 2024 15:08:49 +0000
Message-ID: <331119.rc1702803939@nixpkgs.nixlore.dev>
In-Reply-To: <331119.rc1697504644@nixpkgs.nixlore.dev>
References: <331119@nixpkgs.nixlore.dev> <331119.rc1697504644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331119#discussion_r1702803939
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-ucodegen/package.nix b/pkgs/by-name/am/amd-ucodegen/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "amd-ucodegen";
> +    rev = "0d34b54e396ef300d0364817e763d2c7d1ffff02";
> +    hash = "sha256-pgmxzd8tLqdQ8Kmmhl05C5tMlCByosSrwx2QpBu3UB0=";
> +  };
> +
> +  strictDeps = true;
> +
> +  patches = [ ./validate-family-not-id.patch ];

Implemented remote patch fetching, but I can directly use the fork if needed.
