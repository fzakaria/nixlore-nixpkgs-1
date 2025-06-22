From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Sun, 22 Jun 2025 14:26:46 +0000
Message-ID: <418057.rc2160365236@nixpkgs.nixlore.dev>
In-Reply-To: <418057.patch.407ff82478b2@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev> <418057.patch.407ff82478b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#discussion_r2160365236
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tombi";
> +  version = "0.4.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "tombi-toml";
> +    repo = "tombi";
> +    tag = "v0.4.9";

Fixed it, thank you!
