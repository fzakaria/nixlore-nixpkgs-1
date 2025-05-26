From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 07:09:06 +0000
Message-ID: <411030.rc2106699734@nixpkgs.nixlore.dev>
In-Reply-To: <411030.rc2106687777@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.rc2106687777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2106699734
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux efivar;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    qt6.qttools
> +    qt6.wrapQtAppsHook

Are you using KDE or manually turned on [qt.enable](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=qt.enable)?
