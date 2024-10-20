From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Sun, 20 Oct 2024 18:31:49 +0000
Message-ID: <336494.rc1807918845@nixpkgs.nixlore.dev>
In-Reply-To: <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1807918845
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -1,86 +1,55 @@
> [...]
> -    dontFixup = true;
> -    outputHashMode = "recursive";
> -    outputHash = "sha256-g/uUGfC9TQh0LE8ed51oFY17FySoeTvfaeEpzpNeMao=";
> -  });
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-xD04CD3fevIKZoXpjMo3tRF2r7K2IiMh1cNS7/FNx2I=";
> +  };

Please rebase and regenerate hashes.

See https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2421873637
