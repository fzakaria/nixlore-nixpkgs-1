From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-language-server: init at 0.0.14
Date: Thu, 02 Nov 2023 06:59:21 +0000
Message-ID: <264899.rc1379667383@nixpkgs.nixlore.dev>
In-Reply-To: <264899.rc1379629085@nixpkgs.nixlore.dev>
References: <264899@nixpkgs.nixlore.dev> <264899.rc1379629085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264899#discussion_r1379667383
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailwindcss-language-server/package.nix b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security AppKit ]);
> +
> +  nativeBuildInputs = [ python3 ];
> +
> +  meta = with lib; {
> +    description = "Intelligent Tailwind CSS tooling for Visual Studio Code";
> +    homepage = "https://github.com/tailwindlabs/tailwindcss-intellisense";
> +    license = licenses.mit; # FIXME: nix-init did not found a license

thanks, I just did!
I also just pushed a fix for linux-x86_64
