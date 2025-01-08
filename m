From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-cmd: init at 0.2a0
Date: Wed, 08 Jan 2025 10:53:07 +0000
Message-ID: <359379.rc1906994732@nixpkgs.nixlore.dev>
In-Reply-To: <359379@nixpkgs.nixlore.dev>
References: <359379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359379#discussion_r1906994732
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-cmd/package.nix b/pkgs/by-name/ll/llm-cmd/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  build-system = [
> +    python3Packages.setuptools
> +    # Follows the reasoning from https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681586659 about including llm in build-system
> +    python3Packages.llm
> +  ];
> +
> +  dependencies = (

No need for the parenthesis here.
