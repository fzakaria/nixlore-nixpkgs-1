From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailsy: init at 5.0.0
Date: Mon, 19 Aug 2024 19:04:40 +0000
Message-ID: <332859.rc1722229221@nixpkgs.nixlore.dev>
In-Reply-To: <332859.patch.53798727067f@nixpkgs.nixlore.dev>
References: <332859@nixpkgs.nixlore.dev> <332859.patch.53798727067f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332859#discussion_r1722229221
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "Mailsy";
> +    rev = version;
> +    hash = "sha256-RnOWvu023SOcN83xEEkYFwgDasOmkMwSzJ/QYjvTBDo=";
> +  };
> +
> +  npmDepsHash = "sha256-ljmqNmLvRHPdsKyOdDfECBXHTIExM6nPZF45lqV+pDM=";
> +
> +  npmFlags = ["--legacy-peer-deps"];

The file doesn't seem to be properly formatted. You should format it with [nixfmt](https://github.com/NixOS/nixfmt)
