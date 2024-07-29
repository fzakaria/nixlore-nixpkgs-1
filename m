From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Mon, 29 Jul 2024 05:51:57 +0000
Message-ID: <328295.rc1694603905@nixpkgs.nixlore.dev>
In-Reply-To: <328295.patch.711d9f11ce6c@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev> <328295.patch.711d9f11ce6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#discussion_r1694603905
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  env = {
> +    # nightly features are used
> +    RUSTC_BOOTSTRAP = 1;
> +  };
> +
> +  passthru = {
> +    # TODO: The repo's releases.atom doesn't seem to have any stable releases? This breaks updating for now :/
> +    # updateScript = nix-update-script { };

is this needed?
