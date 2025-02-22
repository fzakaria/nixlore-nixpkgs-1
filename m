From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clive: init at 0.12.9
Date: Sat, 22 Feb 2025 16:45:14 +0000
Message-ID: <384231.rc1966554044@nixpkgs.nixlore.dev>
In-Reply-To: <384231.patch.e2fc0e0fc203@nixpkgs.nixlore.dev>
References: <384231@nixpkgs.nixlore.dev> <384231.patch.e2fc0e0fc203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384231#discussion_r1966554044
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clive/package.nix b/pkgs/by-name/cl/clive/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  ldflags = [
> +    "-X cmd.version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    export HOME=$TMPDIR

I guess it doesn't required.
