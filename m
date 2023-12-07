From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Thu, 07 Dec 2023 19:17:29 +0000
Message-ID: <266102.rc1419497100@nixpkgs.nixlore.dev>
In-Reply-To: <266102.rc1418321511@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.rc1418321511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1419497100
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    installManPage src/wifi-qr.1
> +
> +    runHook postInstall
> +  '';
> +
> +  wrapperPath = lib.makeBinPath [
> +    gnome.zenity

Ah missed that, thanks!
