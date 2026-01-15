From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Thu, 15 Jan 2026 23:35:22 +0000
Message-ID: <423686.rc2696339752@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2679125314@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2679125314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2696339752
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs-slim_22
> +    pnpm_10.configHook
> +    jq
> +    makeWrapper
> +  ];

Applied the requested changes and also bumped version to 2.7.0 since this has been hanging for a while. @gepbird @acid-bong hopefully we can get someone to approve.
