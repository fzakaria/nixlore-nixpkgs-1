From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins.kakoune-catppuccin: init at 2024-03-29
Date: Wed, 14 Aug 2024 14:36:37 +0000
Message-ID: <328730.rc1717056469@nixpkgs.nixlore.dev>
In-Reply-To: <328730.rc1715960239@nixpkgs.nixlore.dev>
References: <328730@nixpkgs.nixlore.dev> <328730.rc1715960239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328730#discussion_r1717056469
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -158,4 +158,21 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
> +    version = "2024-03-29";
> +    src = fetchFromGitHub {
> +      owner = "catppuccin";
> +      repo = "kakoune";
> +      rev = "7f187d9da2867a7fda568b2135d29b9c00cfbb94";
> +      sha256 = "0vfpkmm111srkxshvchqfayv26qbfs85gifv5460nckww914xh39";
> +    };
> +    meta = with lib; {

Yeah, and I forgot to mention the step of adding yourself to the maintainers file. https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers

Since [failing to do this breaks eval](https://gist.github.com/GrahamcOfBorg/25f61596f7ee9f7350900d16b08173e1) let's just skip unless you want to maintain more packages in nixpkgs.
