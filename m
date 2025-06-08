From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 08 Jun 2025 15:23:46 +0000
Message-ID: <392449.rc2134738238@nixpkgs.nixlore.dev>
In-Reply-To: <392449.rc2134671395@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev> <392449.rc2134671395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#discussion_r2134738238
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  perl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "alterware-launcher";
> +  version = "0.10.2";

Thanks!
