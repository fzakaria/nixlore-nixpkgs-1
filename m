From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Sat, 14 Jun 2025 15:15:55 +0000
Message-ID: <376541.rc2146995011@nixpkgs.nixlore.dev>
In-Reply-To: <376541.rc2138521138@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.rc2138521138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2146995011
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  cmakeBuildType = "Release";
> +
> +  strictDeps = true;
> +
> +  preBuild = ''
> +    # build takes 10 years without this set
> +    HOME=(mktemp -d)

I'm not sure what the current line does, usually you would set `$(mktemp -d)`. (The hook is better in any case.)
