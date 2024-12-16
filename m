From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Mon, 16 Dec 2024 23:51:47 +0000
Message-ID: <364975.rc1887719291@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887719291
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      A handy cheatsheet for quickly looking up ANSI escape codes.
> +      Perfect for developers working with terminal color codes and text formatting.
> +    '';
> +    homepage = "https://github.com/NewDawn0/ansi";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ NewDawn0 ];
> +    platforms = lib.platforms.all;

Is that so? (You might want to limit it to platforms supported by Zig)
