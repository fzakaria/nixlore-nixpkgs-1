From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: Fix displaying of results
Date: Wed, 14 May 2025 01:28:17 +0000
Message-ID: <392876.rc2087875296@nixpkgs.nixlore.dev>
In-Reply-To: <392876.patch.a7a3f8fab836@nixpkgs.nixlore.dev>
References: <392876@nixpkgs.nixlore.dev> <392876.patch.a7a3f8fab836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392876#discussion_r2087875296
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
> @@ -38,6 +38,11 @@ let
>      '';
>      distPhase = "true";
>      dontInstall = true;
> +
> +    patches = [
> +      # Update field names to work with pdu v0.11.0

BTW: the breaking change was in the 0.9.3 -> 0.10.0 bump, so maybe update the comment?
