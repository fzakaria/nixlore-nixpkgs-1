From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglycin: init at 1.2.1
Date: Fri, 13 Jun 2025 06:27:40 +0000
Message-ID: <410593.rc2144296259@nixpkgs.nixlore.dev>
In-Reply-To: <410593.rc2143800883@nixpkgs.nixlore.dev>
References: <410593@nixpkgs.nixlore.dev> <410593.rc2143800883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410593#discussion_r2144296259
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  propagatedBuildInputs = [
> +    libseccomp
> +    lcms2
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonBool "glycin-loaders" false)
> +    (lib.mesonBool "libglycin" true)

This is correct, but it may be more readable as when set explicitly, it's also set this way in `glycin-loaders`
