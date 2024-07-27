From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sat, 27 Jul 2024 01:18:16 +0000
Message-ID: <328538.rc1693717662@nixpkgs.nixlore.dev>
In-Reply-To: <328538.rc1693249804@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.rc1693249804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1693717662
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -131,6 +132,41 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
> +    pname = "hop-kak";
> +    version = "0.2.0";
> +
> +    src = fetchgit {
> +      url = "https://git.sr.ht/~hadronized/hop.kak";
> +      rev = "7314ec64809a69e0044ba7ec57a18b43e3b5f005";
> +      sha256 = "/J1iOkM+fkWXGYmzSS72mcBjY2Ew9Rx48I6cO+wlk3E=";
> +    };

this worked, thanks!
