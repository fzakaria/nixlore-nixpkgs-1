From: "peret" <peret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: Fix displaying of results
Date: Wed, 14 May 2025 08:25:53 +0000
Message-ID: <392876.rc2088367772@nixpkgs.nixlore.dev>
In-Reply-To: <392876.rc2087875296@nixpkgs.nixlore.dev>
References: <392876@nixpkgs.nixlore.dev> <392876.rc2087875296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392876#discussion_r2088367772
X-GitHub-Login: peret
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

Thanks, I just updated the branch
