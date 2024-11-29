From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Fri, 29 Nov 2024 02:14:21 +0000
Message-ID: <358030.rc1862844074@nixpkgs.nixlore.dev>
In-Reply-To: <358030.rc1854776976@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev> <358030.rc1854776976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#discussion_r1862844074
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "2.18.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/VueTorrent/VueTorrent/releases/download/v${version}/vuetorrent.zip";
> +    hash = "sha256-Z+N1RgcF67R6hWEfmfBls1+YLWkhEJQuOVqXXJCyptE=";
> +  };
> +
> +  installPhase = ''

@steeleduncan just adding calls to those at the start and end of the `installPhase`? I'll update the PR adding those.
