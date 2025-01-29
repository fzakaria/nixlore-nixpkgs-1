From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotherside: init at 0.9.0
Date: Wed, 29 Jan 2025 14:07:58 +0000
Message-ID: <377190.rc1933947383@nixpkgs.nixlore.dev>
In-Reply-To: <377190.r2581157153@nixpkgs.nixlore.dev>
References: <377190@nixpkgs.nixlore.dev> <377190.r2581157153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377190#discussion_r1933947383
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dotherside/default.nix b/pkgs/development/libraries/dotherside/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    wrapQtAppsHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A C language library for creating bindings for the Qt QML language";

`C language library for creating bindings for the Qt QML language` get rid of preposition
