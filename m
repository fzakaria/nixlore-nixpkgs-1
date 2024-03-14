From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Thu, 14 Mar 2024 08:41:44 +0000
Message-ID: <295600.rc1524460018@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523507838@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523507838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1524460018
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    "-DBRIDGE_REVISION=${src.rev}"
> +    "-DBRIDGE_TAG=v${version}"
> +    "-DBRIDGE_BUILD_ENV=dev"
> +    "-DBRIDGE_APP_VERSION=${version}"
> +  ];
> +
> +in
> +stdenv.mkDerivation {

Yes, much cleaner
