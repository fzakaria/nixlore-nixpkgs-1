From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salut: init at unstable-2022-12-17
Date: Mon, 06 Nov 2023 03:31:11 +0000
Message-ID: <265564.rc1382750133@nixpkgs.nixlore.dev>
In-Reply-To: <265564.rc1382554982@nixpkgs.nixlore.dev>
References: <265564@nixpkgs.nixlore.dev> <265564.rc1382554982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265564#discussion_r1382750133
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    fontconfig
> +    libxkbcommon
> +    wayland
> +  ];
> +
> +  meta = {
> +    description = "A sleek notification daemon for Wayland";

<https://nixos.org/manual/nixpkgs/unstable/#var-meta-description>

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
>
> Wrong: "libpng is a library that allows you to decode PNG images."
>
> Right: ___"A library___ for decoding PNG images"
