From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Wed, 28 May 2025 11:26:22 +0000
Message-ID: <329496.rc2111610903@nixpkgs.nixlore.dev>
In-Reply-To: <329496.rc2111600607@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.rc2111600607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2111610903
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -719,6 +719,11 @@ in
>    leaps = runTest ./leaps.nix;
>    lemmy = runTest ./lemmy.nix;
>    libinput = runTest ./libinput.nix;
> +  lemurs = runTest ./lemurs.nix;
> +  lemurs-wayland = runTest ./lemurs-wayland.nix;
> +  lemurs-wayland-script = runTest ./lemurs-wayland-script.nix;
> +  lemurs-xorg = runTest ./lemurs-xorg.nix;
> +  lemurs-xorg-script = runTest ./lemurs-xorg-script.nix;

Also I suggest squashing all commits which add tests into one, with co-authored-by nullcube

So two commits in total.
