From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Tue, 19 Nov 2024 22:22:51 +0000
Message-ID: <357386.rc1849129731@nixpkgs.nixlore.dev>
In-Reply-To: <357386.rc1849113609@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev> <357386.rc1849113609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#discussion_r1849129731
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
> @@ -5,17 +5,19 @@
>  }:
>  buildGoModule rec {
>    pname = "ocb";
> -  version = "0.112.0";
> +  # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
> +  # whenever that version changes.
> +  version = "0.114.0";

It might be worth moving this package out of pkgs/by-name and have it close to the rest.

The next bigger work is to write a shared updater script.
