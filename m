From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Mon, 28 Apr 2025 08:49:24 +0000
Message-ID: <364692.rc2063207437@nixpkgs.nixlore.dev>
In-Reply-To: <364692.rc1888783018@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.rc1888783018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r2063207437
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  preConfigure = ''
> +    patchShebangs bundle/scripts
> +  '';
> +
> +  # gjs uses the invocation name to add gresource files
> +  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L159
> +  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L37
> +  # To work around this, we manually set the the name

+1 for desktopItem (also bumping this pr as it seems like it is almost done)
