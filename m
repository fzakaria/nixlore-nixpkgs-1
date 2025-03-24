From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mum: init at 0.5.1
Date: Mon, 24 Mar 2025 15:14:52 +0000
Message-ID: <391666.rc2010387231@nixpkgs.nixlore.dev>
In-Reply-To: <391666.rc2008990055@nixpkgs.nixlore.dev>
References: <391666@nixpkgs.nixlore.dev> <391666.rc2008990055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391666#discussion_r2010387231
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mum/package.nix b/pkgs/by-name/mu/mum/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mum";
> +  version = "0.5.1";
> +  src = fetchFromGitHub {
> +    owner = "mum-rs";
> +    repo = pname;
> +    rev = "v${version}";

thanks, applied
