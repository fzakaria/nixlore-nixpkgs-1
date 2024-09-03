From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscep: init at 0.10.0
Date: Tue, 03 Sep 2024 12:42:08 +0000
Message-ID: <336812.rc1741995399@nixpkgs.nixlore.dev>
In-Reply-To: <336812.patch.35c38039443a@nixpkgs.nixlore.dev>
References: <336812@nixpkgs.nixlore.dev> <336812.patch.35c38039443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336812#discussion_r1741995399
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sscep/package.nix b/pkgs/by-name/ss/sscep/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    ./bootstrap.sh
> +  '';
> +
> +  buildInputs = [ openssl ];
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake

`autoReconfHook` I guess? Also is `bootstrap.sh` necessary?
