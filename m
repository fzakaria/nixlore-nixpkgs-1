From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdecl: adopt, migrate to by-name, reformat, modernize, update source, 2.5 -> 2.5-unstable-2024-05-07, add check phase
Date: Wed, 08 May 2024 16:52:26 +0000
Message-ID: <309718.rc1594334645@nixpkgs.nixlore.dev>
In-Reply-To: <309718.rc1594314838@nixpkgs.nixlore.dev>
References: <309718@nixpkgs.nixlore.dev> <309718.rc1594314838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309718#discussion_r1594334645
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  buildInputs = [
> +    gcc
> +    bison
> +    flex
> +    readline
> +    ncurses
> +  ];

> (I can't test, though, I'm on a train from Paris to Cannes with terrible connectivity)

*Hello follow french nixer :o*
