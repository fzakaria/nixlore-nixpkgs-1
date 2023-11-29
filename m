From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.8
Date: Wed, 29 Nov 2023 00:05:54 +0000
Message-ID: <270020.rc1408563184@nixpkgs.nixlore.dev>
In-Reply-To: <270020.patch.b7c363b20dbc@nixpkgs.nixlore.dev>
References: <270020@nixpkgs.nixlore.dev> <270020.patch.b7c363b20dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270020#discussion_r1408563184
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  runHook postBuild
> +'';
> +
> +installPhase = ''
> +  runHook preInstall
> +  make install $makeFlags
> +  runHook postInstall
> +'';

Indentation mistake here :)
