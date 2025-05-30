From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libspiel: init at 1.0.3
Date: Fri, 30 May 2025 18:22:41 +0000
Message-ID: <372795.rc2116390221@nixpkgs.nixlore.dev>
In-Reply-To: <372795.patch.c3e488cb5cbd@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev> <372795.patch.c3e488cb5cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795#discussion_r2116390221
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libspeechprovider/package.nix b/pkgs/by-name/li/libspeechprovider/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    "dev"
> +    # "devdoc"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "project-spiel";
> +    repo = "libspeechprovider";
> +    rev = "SPEECHPROVIDER_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}}";

`}}` -> `}`
