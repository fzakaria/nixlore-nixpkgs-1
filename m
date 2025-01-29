From: "obsoleszenz" <obsoleszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Wed, 29 Jan 2025 14:10:19 +0000
Message-ID: <377421.rc1933952029@nixpkgs.nixlore.dev>
In-Reply-To: <377421.rc1933932876@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.rc1933932876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1933952029
X-GitHub-Login: obsoleszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  configureFlags = [ "--enable-alsa" "--enable-jack" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp xwax  $out/bin/xwax
> +  '';

> runHook {pre,post}Configure?

Thanks, didn't know about runHook, but i guess you meant `{pre|post}Install` ?
