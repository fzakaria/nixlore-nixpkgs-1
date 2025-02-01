From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Sat, 01 Feb 2025 20:42:43 +0000
Message-ID: <375287.rc1938342403@nixpkgs.nixlore.dev>
In-Reply-To: <375287.patch.daa6992e93a4@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev> <375287.patch.daa6992e93a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#discussion_r1938342403
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moondeck-buddy/package.nix b/pkgs/by-name/mo/moondeck-buddy/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  qtEnv =
> +    with qt6;
> +    env "qt-env-custom-${qtbase.version}" [
> +      qthttpserver
> +      qtwebsockets
> +    ];
> +in
> +stdenv.mkDerivation {

switch to finalAttrs pattern
