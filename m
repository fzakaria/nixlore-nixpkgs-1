From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 29 Nov 2024 10:54:43 +0000
Message-ID: <332699.rc1863341628@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.8572051ce8fb@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.8572051ce8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1863341628
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taler/tests/basic.nix b/nixos/tests/taler/tests/basic.nix
> @@ -0,0 +1,270 @@
> [...]
> +    # - nix run .#nixosTests.taler.basic.driver
> +    # or interactively:
> +    # - nix run .#nixosTests.taler.basic.driverInteractive
> +    # - run_tests()
> +
> +    name = "Taler Basic Test";
> +    meta = {
> +      maintainers = [ ];

Any particular reason this is empty?
