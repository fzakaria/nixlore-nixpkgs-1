From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lima: 1.0.7 -> 1.1.1 with extracting lima-additional-guestagents
Date: Mon, 09 Jun 2025 04:20:44 +0000
Message-ID: <415093.rc2135004740@nixpkgs.nixlore.dev>
In-Reply-To: <415093.patch.1afe79e13ce2@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev> <415093.patch.1afe79e13ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093#discussion_r2135004740
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lima-additional-guestagents/package.nix b/pkgs/by-name/li/lima-additional-guestagents/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    findutils
> +  ];
> +  doInstallCheck = true;
> +
> +  # Guest agents for the host's architecture are only in the "lima" package. So, we can't test this by running the binary.
> +  installCheckPhase = ''

Applied in https://github.com/NixOS/nixpkgs/compare/776295e4e942b6b4c1d1b74952836d2fc9b7ec57..701f48bb80878d6f2dd71c67fe51e647eb4c6f1f
