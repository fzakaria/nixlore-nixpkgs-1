From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Tue, 19 Nov 2024 22:11:11 +0000
Message-ID: <357386.rc1849119938@nixpkgs.nixlore.dev>
In-Reply-To: <357386.patch.b7f57e3b18ec@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev> <357386.patch.b7f57e3b18ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#discussion_r1849119938
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +        inherit vendorHash;
> +
> +        nativeBuildInputs = [ installShellFiles ];
> +
> +        # upstream strongly recommends disabling CGO
> +        # additionally dependencies have had issues when GCO was enabled that weren't caught upstream
> +        # https://github.com/open-telemetry/opentelemetry-collector/blob/main/CONTRIBUTING.md#using-cgo

This has gotten a stronger warning and was moved to https://github.com/open-telemetry/opentelemetry-collector/blob/9d2685f404ef65b46152ae80c36ff84f303e3cc6/docs/coding-guidelines.md?plain=1#L311 (permalink)
