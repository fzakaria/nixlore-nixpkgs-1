From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 15:46:44 +0000
Message-ID: <282329.rc1460509870@nixpkgs.nixlore.dev>
In-Reply-To: <282329.rc1460478055@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.rc1460478055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1460509870
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://www.alejandro-colomar.es/src/alx/alx/liba2i.git";
> +    rev = "1d54d788038e671a5f85d79dd932b322247f03e2";
> +    hash = "sha256-HqcQq8I91IYzBsFXoMdiivfc5iBCQcM/QmSw/jbuNhM=";
> +  };
> +
> +  preConfigure = ''

Cool, thanks!
