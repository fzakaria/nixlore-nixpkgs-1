From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Wed, 03 Apr 2024 18:59:25 +0000
Message-ID: <300570.rc1550298422@nixpkgs.nixlore.dev>
In-Reply-To: <300570.patch.6c73fbb9a2c6@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev> <300570.patch.6c73fbb9a2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1550298422
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stem/default.nix b/pkgs/development/tools/stem/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "https://gitlab.torproject.org/tpo/network-health/stem/-/archive/1.8.2/stem-1.8.2.tar.gz";
> +    hash = "sha256-RuHyrFZLDdjw2IwQjX9F5cFqQ2vYuG0W/tlcMnskd1k=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +
> +  doCheck = false;

There are tests, please either solve problems around it or leave a comment near this line to explain why.
