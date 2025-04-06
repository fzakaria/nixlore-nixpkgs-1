From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sun, 06 Apr 2025 05:30:24 +0000
Message-ID: <396483.rc2030043001@nixpkgs.nixlore.dev>
In-Reply-To: <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev> <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#discussion_r2030043001
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-TuD+qHQ6+csK33oCYKfWRtpqH6AmYqvZkli0PtFm8+8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    imagemagick
> +  ];
> +
> +  installPhase = ''

This should probably be split into other phases, as this does more than just install files to the right place.
