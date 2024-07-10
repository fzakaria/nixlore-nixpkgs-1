From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse_m908: init at 3.4
Date: Wed, 10 Jul 2024 13:54:12 +0000
Message-ID: <326060.rc1672314352@nixpkgs.nixlore.dev>
In-Reply-To: <326060@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060#discussion_r1672314352
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mouse_m908/default.nix b/pkgs/os-specific/linux/mouse_m908/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cp mouse_m908.rules $out/lib/udev/rules.d && \
> +    cp examples/* $out/share/doc/mouse_m908 && \
> +    cp README.md $out/share/doc/mouse_m908 && \
> +    cp keymap.md $out/share/doc/mouse_m908 && \
> +    cp mouse_m908.1 $out/share/man/man1
> +  '';
> +
> +  src = fetchFromGitHub {

Better to put src above installPhase
