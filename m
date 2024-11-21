From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pied: init at 0.3.0
Date: Thu, 21 Nov 2024 18:29:46 +0000
Message-ID: <357771.rc1852658363@nixpkgs.nixlore.dev>
In-Reply-To: <357771.rc1851965456@nixpkgs.nixlore.dev>
References: <357771@nixpkgs.nixlore.dev> <357771.rc1851965456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357771#discussion_r1852658363
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Elleo";
> +    repo = "pied";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-I2p3GIb54r9r/phbKJsz/cFw1ECdwZ2RnCYVxjsHzg0=";
> +  };
> +
> +  autoPubspecLock = ./pubspec.lock;

You can generate a `pubspec.lock.json` file by running `yq . pubspec.lock > pubspec.lock.json`
(you have to have the `yq` package installed)
