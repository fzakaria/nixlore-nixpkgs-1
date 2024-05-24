From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Fri, 24 May 2024 09:20:25 +0000
Message-ID: <313761.rc1613163725@nixpkgs.nixlore.dev>
In-Reply-To: <313761.rc1613093144@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.rc1613093144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1613163725
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    cp -r themes/* $out/share/themes/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Everforest theme for GTK based desktop environments";
> +    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.unix;

That is definitely wrong, gtk themes can be used on macOS and other unix-like distributions, and even kinda work on Windows.
