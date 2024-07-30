From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] mdbook-i18n-helpers: 0.3.4 -> 0.3.5
Date: Tue, 30 Jul 2024 09:27:39 +0000
Message-ID: <331043.rc1696643661@nixpkgs.nixlore.dev>
In-Reply-To: <331043.patch.a301bd028f23@nixpkgs.nixlore.dev>
References: <331043@nixpkgs.nixlore.dev> <331043.patch.a301bd028f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331043#discussion_r1696643661
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-i18n-helpers/default.nix b/pkgs/tools/text/mdbook-i18n-helpers/default.nix
> @@ -5,17 +5,19 @@
> [...]
> -    # TODO fix once upstream uses semver for tags again
> -    rev = "refs/tags/mdbook-i18n-helpers-${version}";
> -    hash = "sha256-nIavOBWPyCmCLwPcDbjjG1sa71HObGnhms9sSCAR2iA=";
> +    # Upstream forgot to bump the version in Cargo.lock in 0.3.5
> +    # TODO use git tag again on next release
> +    # https://github.com/google/mdbook-i18n-helpers/pull/216#issuecomment-2255799969
> +    rev = "d80451f48af3f495ad78512865cbe5943928b96c";
> +    hash = "sha256-JMVxSNhMLMfsP+cJkuRUWknZZM7Ji0RjbLqrgjHeg6g=";

Nice that stuff like this also happens to google engineers :laughing:
