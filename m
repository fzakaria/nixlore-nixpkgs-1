From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.zesty: init at 0.1
Date: Sun, 22 Jun 2025 07:40:16 +0000
Message-ID: <418849.rc2160252049@nixpkgs.nixlore.dev>
In-Reply-To: <418849.patch.ca8c81b07cdc@nixpkgs.nixlore.dev>
References: <418849@nixpkgs.nixlore.dev> <418849.patch.ca8c81b07cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418849#discussion_r2160252049
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A Tcl library for rich terminal output";
> +    homepage = "https://github.com/nico-robert/zesty";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ fgaz ];
> +    mainProgram = "zesty";

bin/zesty doesn't even exist.
