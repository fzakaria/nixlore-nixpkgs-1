From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Tue, 16 Jul 2024 06:42:36 +0000
Message-ID: <323958.rc1678841481@nixpkgs.nixlore.dev>
In-Reply-To: <323958.rc1678735277@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.rc1678735277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1678841481
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib-bin/package.nix b/pkgs/by-name/pa/paperlib-bin/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      pname
> +      version
> +      src
> +      meta
> +      passthru
> +      ;
> +
> +    sourceRoot = ".";

Absolutely right. not required
