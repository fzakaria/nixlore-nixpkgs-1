From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Mon, 30 Sep 2024 20:45:49 +0000
Message-ID: <339059.rc1781715023@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1781600028@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1781600028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1781715023
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  version = "4.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ente-io";
> +    repo = "ente";
> +    rev = "auth-v${version}";
> +    hash = "sha256-O3Q3+0fOBQBMc+E1FxzhsnvwTO/9UPTs/cmKK0Tiavc=";
> +  };

Sparse checkout means a git clone instead of a tarball fetch. No idea if the quicker tarball fetch merits the size increase though.
