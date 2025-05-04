From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.asyncpraw: init at 7.8.1
Date: Sun, 04 May 2025 10:41:33 +0000
Message-ID: <403929.rc2072581939@nixpkgs.nixlore.dev>
In-Reply-To: <403929.rc2072453395@nixpkgs.nixlore.dev>
References: <403929@nixpkgs.nixlore.dev> <403929.rc2072453395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403929#discussion_r2072581939
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncpraw/default.nix b/pkgs/development/python-modules/asyncpraw/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "asyncpraw";
> +    tag = "v${version}";
> +    hash = "sha256-glWAQoUjMFbjU3C4+MGuRGSGJS9mun15+6udMPCf9nU=";
> +  };
> +
> +  patches = [
> +    ./relax_aiosqlite_version.patch
> +  ];

Done, TIL.
