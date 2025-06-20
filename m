From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastchess: init at 1.4.0-alpha
Date: Fri, 20 Jun 2025 08:34:35 +0000
Message-ID: <418338.rc2158358055@nixpkgs.nixlore.dev>
In-Reply-To: <418338.rc2158353297@nixpkgs.nixlore.dev>
References: <418338@nixpkgs.nixlore.dev> <418338.rc2158353297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418338#discussion_r2158358055
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastchess/package.nix b/pkgs/by-name/fa/fastchess/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Versatile command-line tool designed for running chess engine tournaments";
> +    homepage = "https://github.com/Disservin/fastchess";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Zirconium419122 ];
> +    platforms = lib.platforms.linux;

Will do.
