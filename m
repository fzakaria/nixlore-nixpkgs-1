From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Fri, 20 Jun 2025 07:56:43 +0000
Message-ID: <418299.rc2158287386@nixpkgs.nixlore.dev>
In-Reply-To: <418299.r2944924193@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev> <418299.r2944924193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#discussion_r2158287386
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-usage-monitor/package.nix b/pkgs/by-name/cl/claude-code-usage-monitor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  python3,
> +  makeWrapper,
> +  bun,
> +  nodejs,
> +}:
> +
> +let
> +  # Create ccusage dependencies as a FOD

This comment is not necessary.
