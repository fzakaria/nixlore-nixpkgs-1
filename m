From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Mon, 23 Sep 2024 21:33:46 +0000
Message-ID: <341239.rc1772161939@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1770741749@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1770741749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1772161939
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    xorg.libX11
> +    xorg.libxcb
> +    zenity
> +  ];
> +
> +  cmakeFlags = [
> +    "-DFETCHCONTENT_SOURCE_DIR_TACENT=${tacent.src}"
> +    "-DPACKAGE_NIX=True"

Is this necessary? I didn't see any other packages using it.
