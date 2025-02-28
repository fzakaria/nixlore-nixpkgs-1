From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Fri, 28 Feb 2025 19:38:36 +0000
Message-ID: <382957.rc1975926364@nixpkgs.nixlore.dev>
In-Reply-To: <382957.patch.9ad8aafad28f@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev> <382957.patch.9ad8aafad28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#discussion_r1975926364
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    boost
> +    fmt_11
> +    openssl
> +    sv-lang
> +    mimalloc.dev

No need to specify `.dev`, this is done automagically behind the scenes.
