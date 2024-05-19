From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Sun, 19 May 2024 13:00:47 +0000
Message-ID: <312231.rc1606028028@nixpkgs.nixlore.dev>
In-Reply-To: <312231.patch.c99246f169aa@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev> <312231.patch.c99246f169aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#discussion_r1606028028
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/cyclonedx-php-composer/default.nix b/pkgs/development/php-packages/cyclonedx-php-composer/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    owner = "CycloneDX";
> +    repo = "cyclonedx-php-composer";
> +    rev = "v${version}";
> +    hash = "sha256-0fb1QiuVJqcB7CAEyB0y60/O9iiibT06mccZYe52dFQ=";
> +  };
> +
> +  composerLock = ./composer.lock;
> +  vendorHash = "sha256-QPlHWXXksetNSsv3olmCtPA/VsFVPV09rYQEsPezZoE=";

Shouldn't this one have meta attrs?
