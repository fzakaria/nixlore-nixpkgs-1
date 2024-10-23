From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpi: init at 1.0.6
Date: Wed, 23 Oct 2024 15:45:26 +0000
Message-ID: <349522.rc1813073057@nixpkgs.nixlore.dev>
In-Reply-To: <349522.rc1811947776@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev> <349522.rc1811947776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522#discussion_r1813073057
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "tpi";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "turing-machines";
> +    repo = "tpi";
> +    rev = "v1.0.6";

You can apply all suggestions and have a single commit `tpi: init at 1.0.6`
