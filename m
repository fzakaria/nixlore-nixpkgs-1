From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Fri, 21 Feb 2025 17:04:04 +0000
Message-ID: <378980.rc1965887357@nixpkgs.nixlore.dev>
In-Reply-To: <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev> <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#discussion_r1965887357
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    meta = {
> +      mainProgram = "exiled-exchange-2";
> +      description = "Path of Exile 2 overlay program for price checking items, among many other loved features.";
> +      homepage = "https://github.com/Kvan7/Exiled-Exchange-2";
> +      downloadPage = "https://github.com/Kvan7/Exiled-Exchange-2/releases";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [guno327];
> +      platforms = ["x86_64-linux"];

Compiling from source could also make it available for other platforms.
