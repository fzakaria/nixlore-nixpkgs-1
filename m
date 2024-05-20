From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 20 May 2024 21:28:26 +0000
Message-ID: <313173.rc1607309377@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607063982@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607063982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607309377
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17180,7 +17180,7 @@ with pkgs;
>    };
>  
>    inherit (beam.interpreters)
> -    erlang erlang_27-rc3 erlang_26 erlang_25 erlang_24
> +    erlang erlang_27 erlang_26 erlang_25 erlang_24

To be honest, the commit messages for the latter two I am unsure of the convention

- `erlang: init at 27.0`: seems correct
- `erlang: erlang_27-rc3 -> erlang_27`: seems okay, deprecate one in favor of another
- `erlang: erlang_25 -> erlang_27 (latest version)`: totally unsure, `erlang: latest version to 27.0`?
