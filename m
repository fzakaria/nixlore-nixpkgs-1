From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Fri, 24 May 2024 06:31:13 +0000
Message-ID: <313490.rc1612906985@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1608963242@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1608963242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1612906985
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "sequoia-wot";
> +    rev = "v${version}";
> +    hash = "sha256-qSf2uESsMGUEvAiRefpwxHKyizbq5Sst3SpjKaMIWTQ=";
> +  };
> +
> +  cargoPatches = [
> +    ./01-cargo-lock.patch
> +    ./02-cargo-toml.patch

@Cryolitia thanks for explaining, I pushed a commit that changes this, tell me what do you think about it.
