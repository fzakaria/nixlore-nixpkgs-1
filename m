From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 20:33:53 +0000
Message-ID: <417630.rc2153120846@nixpkgs.nixlore.dev>
In-Reply-To: <417630.r2937018635@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.r2937018635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153120846
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "structurizr-cli";
> +  version = "v2025.05.28";
> +
> +  src = fetchurl {
> +    url = "https://github.com/structurizr/cli/releases/download/v${version}/structurizr-cli.zip";
> +    sha256 = "1iddrn56vadf7mryc2gicg99aknw84bgwmn01dg7awn2vixpzs5v";

Please use `hash` instead of `sha256`.
