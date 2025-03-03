From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 20:58:03 +0000
Message-ID: <386368.rc1978184503@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1977968734@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1977968734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1978184503
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limine/checksum.nix b/nixos/tests/limine/checksum.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ];
> +    nodes.machine =
> +      { ... }:
> +      {
> +        virtualisation.useBootLoader = true;
> +        virtualisation.useEFIBoot = true;
> +
> +        boot.loader.efi.canTouchEfiVariables = true;

I've been trying to add a BIOS test for the past 2 hours.
I can't write a test for that.
