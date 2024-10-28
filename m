From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctune: init at 1.3.2
Date: Mon, 28 Oct 2024 23:39:01 +0000
Message-ID: <346944.rc1819897039@nixpkgs.nixlore.dev>
In-Reply-To: <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
References: <346944@nixpkgs.nixlore.dev> <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346944#discussion_r1819897039
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctune/package.nix b/pkgs/by-name/ct/ctune/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    SDL2
> +    lame
> +    json_c
> +    ncurses
> +    libuuid
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=''" ];

It's not immediately clear to me what this intends to do. Please explain it in a code comment.
