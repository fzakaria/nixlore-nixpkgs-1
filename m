From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 18:43:09 +0000
Message-ID: <394621.rc2596511439@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596483353@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596483353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596511439
X-GitHub-Login: qvalentin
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

I would say also at runtime.

https://nextjs.org/telemetry
