From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synochat: init at 1.2.3-0232
Date: Fri, 07 Feb 2025 23:04:31 +0000
Message-ID: <378881.rc1947299623@nixpkgs.nixlore.dev>
In-Reply-To: <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
References: <378881@nixpkgs.nixlore.dev> <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378881#discussion_r1947299623
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synochat/package.nix b/pkgs/by-name/sy/synochat/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    expat
> +    libxkbcommon
> +    gnome.gvfs
> +    harfbuzzFull
> +    udev
> +  ];
> +  meta = {
> +    license = lib.licenses.unfree;

add description, changelog, and hompage, sort to fit others packages conventions, add spacing above
