From: "fqidz" <fqidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfcgal: init at 1.5.2
Date: Mon, 02 Sep 2024 16:41:00 +0000
Message-ID: <338058.rc1741122944@nixpkgs.nixlore.dev>
In-Reply-To: <338058.rc1740954386@nixpkgs.nixlore.dev>
References: <338058@nixpkgs.nixlore.dev> <338058.rc1740954386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338058#discussion_r1741122944
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/SFCGAL/package.nix b/pkgs/by-name/sf/SFCGAL/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "sfcgal";
> +    repo = "SFCGAL";
> +    rev = "v${version}";
> +    hash = "sha256-fK1PfLm6n05PhH/sT6N/hQtH5Z6+Xc1nUCS1NYpLDcY=";
> +  };
> +
> +  # note from https://sfcgal.gitlab.io/SFCGAL/installation.html:
> +  #   Optional dependencies for viewer and 3D format export:

I'm not sure if we need to add this, as it seems the program it's referring to ([SFCGAL-viewer](https://gitlab.com/Oslandia/SFCGAL-viewer)) has been inactive for about 8 years. But if you'd prefer, I'll be happy to try to add it!

edit: It seems I made it sound like it's a feature of the library and not another program, so any confusion there is completely my fault. (tbh I also didn't know it was another program :sweat_smile:)
