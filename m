From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-kcl: init at 0.9.0
Date: Sat, 22 Mar 2025 22:07:16 +0000
Message-ID: <391282.rc2008955957@nixpkgs.nixlore.dev>
In-Reply-To: <391282.rc2008483763@nixpkgs.nixlore.dev>
References: <391282@nixpkgs.nixlore.dev> <391282.rc2008483763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391282#discussion_r2008955957
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-GD4C4jlxVMpJ/bhpQ3VDkBMBBQkXyhMMga+WhVdvI/I=";
> +
> +  ldflags = [
> +    "-X kcl-lang.io/kubectl-kcl/cmd.Version=${version}"
> +  ];
> +
> +  meta = with lib; {

amended
