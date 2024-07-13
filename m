From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:55:42 +0000
Message-ID: <307068.rc1676928323@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676928323
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -226,6 +230,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://github.com/systemd/systemd/pull/33258
> +    # Remove after 256.3
> +    (fetchpatch {
> +      url = "https://github.com/systemd/systemd/compare/b268a71069786a45460807967e669d505ba3c5a2..f26b2ec46118a4493608618da2253bb9dfc6b517.patch";
> +      hash = "sha256-OmuPDm3NykrDeNTA3NcYt9iTXEUFwKJ5apPP4KqtABg=";
> +    })
> +
> +    # https://github.com/systemd/systemd/pull/33400

- https://github.com/systemd/systemd/pull/33400
