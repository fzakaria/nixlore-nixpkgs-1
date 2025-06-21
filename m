From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xjobs: 20200726 -> 20250209
Date: Sat, 21 Jun 2025 17:53:49 +0000
Message-ID: <414389.rc2160101107@nixpkgs.nixlore.dev>
In-Reply-To: <414389.patch.dfcfc6c1c0e3@nixpkgs.nixlore.dev>
References: <414389@nixpkgs.nixlore.dev> <414389.patch.dfcfc6c1c0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414389#discussion_r2160101107
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xj/xjobs/package.nix b/pkgs/by-name/xj/xjobs/package.nix
> @@ -8,45 +8,52 @@
> [...]
>      installShellFiles
>      which
>    ];
> -  buildInputs = [
> -    ncurses
> -  ];
> +
> +  buildInputs = [ ncurses ];

Same remark as in the other PR. Please, leave those lines as is.
