From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrar-free: init at 0.1.3
Date: Mon, 08 Jan 2024 21:26:43 +0000
Message-ID: <279653.rc1445357043@nixpkgs.nixlore.dev>
In-Reply-To: <279653.rc1445315757@nixpkgs.nixlore.dev>
References: <279653@nixpkgs.nixlore.dev> <279653.rc1445315757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279653#discussion_r1445357043
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      special care has been taken to ensure it meets most user's needs.
> +    '';
> +    homepage = "https://gitlab.com/bgermann/unrar-free";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "unrar";
> +    maintainers = with lib.maintainers; [ thiagokokada ];
> +    platforms = lib.platforms.unix;
> +    broken = stdenv.isDarwin;

> Should have put `platforms.linux` there :facepalm:.

Do you want to open a PR @wegank ?
