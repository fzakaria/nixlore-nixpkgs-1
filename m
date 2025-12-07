From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 20:41:46 +0000
Message-ID: <394621.rc2596588300@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596483353@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596483353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596588300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    prisma
> +  ];
> +
> +  env = {
> +    NEXT_TELEMETRY_DISABLED = 1;

Right, but you have to put it in makeWrapper for that.
