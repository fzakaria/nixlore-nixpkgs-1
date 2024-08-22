From: "Kaisrlik" <Kaisrlik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 71.1 -> 79
Date: Thu, 22 Aug 2024 12:10:52 +0000
Message-ID: <322392.rc1726936872@nixpkgs.nixlore.dev>
In-Reply-To: <322392.rc1726904800@nixpkgs.nixlore.dev>
References: <322392@nixpkgs.nixlore.dev> <322392.rc1726904800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322392#discussion_r1726936872
X-GitHub-Login: Kaisrlik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
> @@ -1,50 +1,50 @@
> [...]
> -      which
> -    ];
> +  nativeBuildInputs = [ meson ninja pkg-config ];
>  
> -  buildInputs =
> -    [ json_c kmod util-linux udev keyutils
> -    ];
> +  buildInputs = [ asciidoctor iniparser json_c keyutils kmod udev util-linux ];

yes, it seem it has cli api - https://asciidoctor.org/#command-line-interface-cli , I guess I suppose to move it to nativeBuildInputs, right?
