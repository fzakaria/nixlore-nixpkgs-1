From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polarity: init at unstable-2024-06-28
Date: Sat, 29 Jun 2024 19:08:00 +0000
Message-ID: <323373.rc1659963920@nixpkgs.nixlore.dev>
In-Reply-To: <323373.patch.fc377c78fae4@nixpkgs.nixlore.dev>
References: <323373@nixpkgs.nixlore.dev> <323373.patch.fc377c78fae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323373#discussion_r1659963920
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "polarity-lang";
> +    repo = "polarity";
> +    rev = "59bd7a2c3c3d0a61b25d3bb85b9d21f7b3fef343";
> +    hash = "sha256-85uo2GAGxWAWwN2vyhUqwz28Ofb+2eOSuetzovAle+A=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

This is IFD, please vendor the lock file.
