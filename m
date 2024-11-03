From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.examples: init at 1.0.2
Date: Sun, 03 Nov 2024 10:37:22 +0000
Message-ID: <299322.rc1826951069@nixpkgs.nixlore.dev>
In-Reply-To: <299322.rc1798931588@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev> <299322.rc1798931588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322#discussion_r1826951069
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/examples/default.nix b/pkgs/development/python-modules/examples/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    pydantic_1
> +  ];

Removed, thanks!
