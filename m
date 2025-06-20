From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastchess: init at 1.4.0-alpha
Date: Fri, 20 Jun 2025 07:42:46 +0000
Message-ID: <418338.rc2158265087@nixpkgs.nixlore.dev>
In-Reply-To: <418338.patch.883f69c01aca@nixpkgs.nixlore.dev>
References: <418338@nixpkgs.nixlore.dev> <418338.patch.883f69c01aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418338#discussion_r2158265087
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastchess/package.nix b/pkgs/by-name/fa/fastchess/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    make install PREFIX=$out
> +  '';
> +
> +  meta = {

New packages must have maintainers
