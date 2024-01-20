From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 14:45:59 +0000
Message-ID: <282329.rc1460478055@nixpkgs.nixlore.dev>
In-Reply-To: <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1460478055
X-GitHub-Login: AndersonTorres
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

```suggestion
  postPatch = ''
```

P.S.: IIRC some of those vars can be set via `makeFlags`.
