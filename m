From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins.kakoune-catppuccin: init at 2024-03-29
Date: Tue, 13 Aug 2024 21:38:11 +0000
Message-ID: <328730.rc1715956508@nixpkgs.nixlore.dev>
In-Reply-To: <328730.patch.3212a3719697@nixpkgs.nixlore.dev>
References: <328730@nixpkgs.nixlore.dev> <328730.patch.3212a3719697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328730#discussion_r1715956508
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -158,4 +158,21 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
> +  kakoune-catppuccin = buildKakounePluginFrom2Nix {
> +    pname = "kakoune-catppuccin";
> +    version = "2024-03-29";
> +    src = fetchFromGitHub {
> +      owner = "catppuccin";
> +      repo = "kakoune";
> +      rev = "7f187d9da2867a7fda568b2135d29b9c00cfbb94";
> +      sha256 = "0vfpkmm111srkxshvchqfayv26qbfs85gifv5460nckww914xh39";

```suggestion
      hash = "sha256-acBOQuJ8MgsMKdvFV5B2CxuxvXIYsg11n1mHEGqd120=";
```
