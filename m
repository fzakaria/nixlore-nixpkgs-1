From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Wed, 10 Apr 2024 12:21:43 +0000
Message-ID: <279599.rc1559339711@nixpkgs.nixlore.dev>
In-Reply-To: <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1559339711
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugdom2/package.nix b/pkgs/by-name/bu/bugdom2/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +    SDL2
> +  ];
> +
> +  buildInputs = [
> +    SDL2

Seems like we should include libGL as well (and not only for darwin?)
See ofBorg failure on darwin: https://github.com/NixOS/nixpkgs/pull/279599/checks?check_run_id=21189764100
