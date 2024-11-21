From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-player: init at unstable-2024-03-13
Date: Thu, 21 Nov 2024 08:23:23 +0000
Message-ID: <350710.rc1851565291@nixpkgs.nixlore.dev>
In-Reply-To: <350710.rc1812778952@nixpkgs.nixlore.dev>
References: <350710@nixpkgs.nixlore.dev> <350710.rc1812778952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350710#discussion_r1851565291
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/pop-os/cosmic-player";
> +    description = "Media Player for the COSMIC Desktop Environment";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ jh-devv ];
> +    platforms = lib.platforms.linux;

Not resolved?
