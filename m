From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teams-for-linux: 1.4.27 -> 1.9.5
Date: Wed, 28 Aug 2024 16:07:52 +0000
Message-ID: <337868.rc1734954786@nixpkgs.nixlore.dev>
In-Reply-To: <337868.rc1734950714@nixpkgs.nixlore.dev>
References: <337868@nixpkgs.nixlore.dev> <337868.rc1734950714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337868#discussion_r1734954786
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +        -c.electronDist=electron-dist \
> +        -c.electronVersion=${electron_30.version}
> +  '';
> +
> +  installPhase = ''
> +      runHook preInstall
> +
> +    ${lib.optionalString (stdenvNoCC.isLinux) ''

Updated, let me know if it's what you were thinking.
