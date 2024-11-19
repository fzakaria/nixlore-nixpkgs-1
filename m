From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Tue, 19 Nov 2024 22:03:59 +0000
Message-ID: <357386.rc1849113609@nixpkgs.nixlore.dev>
In-Reply-To: <357386.patch.1f62f5853591@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev> <357386.patch.1f62f5853591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#discussion_r1849113609
X-GitHub-Login: flokli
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

Is there a way to keep the hashes closer to this version number?

Theres *two* places with hashes in `releases.nix`, pretty far apart and it's probably only a matter of time until some are forgotten to be updated.
