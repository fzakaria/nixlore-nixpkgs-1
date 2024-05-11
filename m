From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 11 May 2024 12:32:41 +0000
Message-ID: <307074.rc1597441091@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1597441091
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/Sepero/temp-throttle";
> +    description =
> +      "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
> +    mainProgram = "temp-throttle";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.Sepero ];

You need to add yourself to [maintainer-list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#individual-maintainer-list) first.
