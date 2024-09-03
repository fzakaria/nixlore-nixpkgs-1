From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ac-library: init at 1.5.1
Date: Tue, 03 Sep 2024 21:18:42 +0000
Message-ID: <338071.rc1742703004@nixpkgs.nixlore.dev>
In-Reply-To: <338071.patch.3505c3745a34@nixpkgs.nixlore.dev>
References: <338071@nixpkgs.nixlore.dev> <338071.patch.3505c3745a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338071#discussion_r1742703004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    python3
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $dev/include/atcoder
> +    install -m644 ${finalAttrs.src}/atcoder/* $dev/include/atcoder/

Why don't we take the files from cwd?
