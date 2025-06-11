From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Wed, 11 Jun 2025 18:23:06 +0000
Message-ID: <413330.rc2140814189@nixpkgs.nixlore.dev>
In-Reply-To: <413330.rc2139980815@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.rc2139980815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2140814189
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    krb5
> +    xcbutilcursor
> +    xcbutilkeysyms
> +    xcbutilwm
> +  ];
> +
> +  unpackPhase = ''
> +    ar p $src data.tar.xz | tar -xJ

Yes but I don't understand why aur do this using ar
