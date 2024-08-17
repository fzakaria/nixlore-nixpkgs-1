From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-parallel: init 1.18.1
Date: Sat, 17 Aug 2024 11:37:18 +0000
Message-ID: <334966.rc1720763036@nixpkgs.nixlore.dev>
In-Reply-To: <334966.rc1720760689@nixpkgs.nixlore.dev>
References: <334966@nixpkgs.nixlore.dev> <334966.rc1720760689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334966#discussion_r1720763036
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Fast command line app in rust/tokio to run commands in parallel. Similar interface to GNU parallel or xargs plus useful features.";
> +    homepage = "https://github.com/aaronriekenberg/rust-parallel";
> +    license = licenses.mit;
> +    mainProgram = "rust-parallel";
> +    maintainers = with maintainers; [ sedlund ];
> +    platforms = platforms.linux;
> +  };

Thanks, updated.  Wanted the description to emphasize that it can be a much faster drop in replacement for GNU parallel.
