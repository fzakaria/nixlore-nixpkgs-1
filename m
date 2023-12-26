From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat-cli: init at 1.1.0
Date: Tue, 26 Dec 2023 20:12:20 +0000
Message-ID: <275801.rc1436598978@nixpkgs.nixlore.dev>
In-Reply-To: <275801.rc1436598249@nixpkgs.nixlore.dev>
References: <275801@nixpkgs.nixlore.dev> <275801.rc1436598249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275801#discussion_r1436598978
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat-cli/package.nix b/pkgs/by-name/go/goat-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ./mock-fix.patch
> +  ];
> +
> +  # Checks currently fail because of an issue with github.com/studio-b12/goat/mocks
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An integration testing tool for HTTP APIs uisng a simple script language.";

fixed in https://github.com/NixOS/nixpkgs/commit/c90aeb96b1da9065cc36833e77f865be9bb804e0
