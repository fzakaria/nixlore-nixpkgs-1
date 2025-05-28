From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebius: init at 0.12.64
Date: Wed, 28 May 2025 19:00:59 +0000
Message-ID: <411625.rc2112562663@nixpkgs.nixlore.dev>
In-Reply-To: <411625.rc2112492815@nixpkgs.nixlore.dev>
References: <411625@nixpkgs.nixlore.dev> <411625.rc2112492815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411625#discussion_r2112562663
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebius/package.nix b/pkgs/by-name/ne/nebius/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  installShellFiles,
> +  buildPackages,
> +  withShellCompletions ? stdenv.hostPlatform.emulatorAvailable buildPackages,
> +  # tests
> +  testers,
> +}:
> +let
> +  pname = "nebius";

I'm saying it can probably go inside the derivation because it's only used once.
