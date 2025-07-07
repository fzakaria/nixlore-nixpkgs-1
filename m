From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Mon, 07 Jul 2025 18:27:10 +0000
Message-ID: <416560.rc2190781551@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2190781551
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  ];
> +
> +  # set version for the app
> +  # set some files to use dart-3.8.0 as they use null-aware-elements
> +  # TODO - remove file patches once https://github.com/NixOS/nixpkgs/pull/410532 is merged
> +  patches = [
> +    ./version_dart_3p8.patch
> +  ];

removed that section.
