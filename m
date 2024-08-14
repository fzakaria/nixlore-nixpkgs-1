From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins.kakoune-catppuccin: init at 2024-03-29
Date: Wed, 14 Aug 2024 13:41:55 +0000
Message-ID: <328730.rc1716954353@nixpkgs.nixlore.dev>
In-Reply-To: <328730.rc1715957763@nixpkgs.nixlore.dev>
References: <328730@nixpkgs.nixlore.dev> <328730.rc1715957763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328730#discussion_r1716954353
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -158,4 +158,21 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
>        platforms = platforms.all;
>      };
>    };
> +
> +  kakoune-catppuccin = buildKakounePluginFrom2Nix {
> +    pname = "kakoune-catppuccin";
> +    version = "2024-03-29";

done
