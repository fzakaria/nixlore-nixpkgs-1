From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snmpsim: init at 1.1.7
Date: Sun, 24 Nov 2024 10:13:58 +0000
Message-ID: <357596.rc1855413942@nixpkgs.nixlore.dev>
In-Reply-To: <357596.rc1855182119@nixpkgs.nixlore.dev>
References: <357596@nixpkgs.nixlore.dev> <357596.rc1855182119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357596#discussion_r1855413942
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snmpsim/default.nix b/pkgs/development/python-modules/snmpsim/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ku2u6/sMGf4P716B9qlhCNerslZ3txQh7V+Bq7DUvVk=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [ pysnmp ];
> +

Yes, but I do not know what module to import. There is no root module. Should I import-check every submodule?
