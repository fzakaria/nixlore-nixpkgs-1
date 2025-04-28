From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Mon, 28 Apr 2025 20:48:09 +0000
Message-ID: <329496.rc2064620803@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.62c1e97c35a7@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.62c1e97c35a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2064620803
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -715,7 +715,7 @@ in
>    lavalink = runTest ./lavalink.nix;
>    leaps = handleTest ./leaps.nix { };
>    lemmy = handleTest ./lemmy.nix { };
> -  libinput = handleTest ./libinput.nix { };
> +  lemurs = handleTest ./lemurs.nix { };

I can only assume that removing the libinput test is not intentional?
