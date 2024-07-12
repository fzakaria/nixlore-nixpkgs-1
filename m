From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Fri, 12 Jul 2024 15:06:24 +0000
Message-ID: <325545.rc1676076949@nixpkgs.nixlore.dev>
In-Reply-To: <325545.rc1675662905@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.rc1675662905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1676076949
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-MnRUl6hDfl1NGcV2cXZO+WxVqWUD4TmhP+KkMEYVve8=";
> +  };
> +
> +  stop-words = python3Packages.buildPythonApplication rec {

I'm hesitant to package this since it's just a python wrapper around a bunch of stop words in multiple languages. Kinda like seclists.
