From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sat, 27 Jul 2024 01:18:30 +0000
Message-ID: <328538.rc1693717686@nixpkgs.nixlore.dev>
In-Reply-To: <328538.rc1693250104@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.rc1693250104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1693717686
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -131,6 +132,41 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
> +      rev = "7314ec64809a69e0044ba7ec57a18b43e3b5f005";
> +      sha256 = "/J1iOkM+fkWXGYmzSS72mcBjY2Ew9Rx48I6cO+wlk3E=";
> +    };
> +    cargoHash = "sha256-EjSj/+BysGwJBxK6Ccg2+pXHdB2Lg3dxIURRsSVTHVY=";
> +
> +    # hop.kak uses the current git rev as the version info under
> +    # the help flag. First, patch out the git call...
> +    patches = [ ./patches/hop-kak-no-git.patch ];

and the sed as well. thanks!
