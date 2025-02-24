From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Mon, 24 Feb 2025 00:18:52 +0000
Message-ID: <382957.rc1966943984@nixpkgs.nixlore.dev>
In-Reply-To: <382957.patch.9ad8aafad28f@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev> <382957.patch.9ad8aafad28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#discussion_r1966943984
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  };
> +
> +  fmtlib = fmt.overrideAttrs (oldAttrs: {
> +    version = fmtver;
> +    src = fmtsrc;
> +  });
> +
> +  boostlib = boost182;

We should ideally use newer boost versions.
I understand that creating compatibility patches can be difficult, so I won't complain if you don't.
