From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Fri, 22 Nov 2024 21:58:35 +0000
Message-ID: <358030.rc1854776976@nixpkgs.nixlore.dev>
In-Reply-To: <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev> <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#discussion_r1854776976
X-GitHub-Login: steeleduncan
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

needs `runHook preInstall` and `runHook postInstall`
