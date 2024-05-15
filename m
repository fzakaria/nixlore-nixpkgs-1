From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] treewide: adopt some packages with no maintainers
Date: Wed, 15 May 2024 10:30:53 +0000
Message-ID: <311853.rc1601380461@nixpkgs.nixlore.dev>
In-Reply-To: <311853.patch.0798a0534972@nixpkgs.nixlore.dev>
References: <311853@nixpkgs.nixlore.dev> <311853.patch.0798a0534972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311853#discussion_r1601380461
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/fte/package.nix b/pkgs/by-name/ft/fte/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    url = "mirror://sourceforge/fte/fte-20110708-src.zip";
> +    hash = "sha256-1jEcVC0/DyiQpUpmHDtnIo4nuJS0Fk6frynwFPJUSZ4=";
> +  };
> +
> +  ftecommon = fetchurl {
> +    url = "mirror://sourceforge/fte/fte-20110708-common.zip";
> +    hash = "sha256-WEEVeLMZWHZfQtK/Kbeu3Z+RaVXCwZyWkJocA+Akavc=";
> +  };

Where does 0.50.02 come from?
