From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-embassy: init at 0.3.4
Date: Wed, 12 Mar 2025 15:48:55 +0000
Message-ID: <386666.rc1991797801@nixpkgs.nixlore.dev>
In-Reply-To: <386666.patch.5e3c7b0bfb2c@nixpkgs.nixlore.dev>
References: <386666@nixpkgs.nixlore.dev> <386666.patch.5e3c7b0bfb2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386666#discussion_r1991797801
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-embassy/package.nix b/pkgs/by-name/ca/cargo-embassy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "adinack";
> +    repo = "cargo-embassy";
> +    tag = "${version}";
> +    hash = "sha256-/v4qgoXHkhJyD22GG0sRR32CcEYNOhmCSG5qDS7Csk4=";
> +  };
> +
> +  # Upstream doesn't commit Cargo.lock

Please ask upstream to include Cargo.lock. We try to avoid storing lockfiles in nixpkgs.
