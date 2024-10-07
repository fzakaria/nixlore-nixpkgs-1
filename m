From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhsrvany: init at 1.1
Date: Mon, 07 Oct 2024 20:29:15 +0000
Message-ID: <345977.rc1790835230@nixpkgs.nixlore.dev>
In-Reply-To: <345977.rc1790833247@nixpkgs.nixlore.dev>
References: <345977@nixpkgs.nixlore.dev> <345977.rc1790833247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345977#discussion_r1790835230
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhsrvany/package.nix b/pkgs/by-name/rh/rhsrvany/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-eeEiAdm7NO5fFYKtHQbeBq4RhP8Xwgw2p2Wkm+n0EWM=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  configureFlags = [ "--bindir=${placeholder "out"}/share/" ];

Perhaps put the rationale in a code comment?
