From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 2.0-unstable-2023-03-29 -> 2.0.20240610
Date: Mon, 06 Jan 2025 02:33:51 +0000
Message-ID: <371038.rc1903521969@nixpkgs.nixlore.dev>
In-Reply-To: <371038.patch.d36864bd0c03@nixpkgs.nixlore.dev>
References: <371038@nixpkgs.nixlore.dev> <371038.patch.d36864bd0c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371038#discussion_r1903521969
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiramisu/package.nix b/pkgs/by-name/ti/tiramisu/package.nix
> @@ -9,14 +9,12 @@
> [...]
>      owner = "Sweets";
> -    repo = "tiramisu";
> -    # FIXME: use the current HEAD commit as upstream has no releases since 2021
> -    rev = "5dddd83abd695bfa15640047a97a08ff0a8d9f9b";
> +    repo = pname;
> +    rev = version;
>      hash = "sha256-owYk/YFwJbqO6/dbGKPE8SnmmH4KvH+o6uWptqQtpfI=";
>    };

remove with lib in meta
