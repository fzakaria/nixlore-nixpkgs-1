From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Wed, 05 Feb 2025 06:41:05 +0000
Message-ID: <379452.rc1942322139@nixpkgs.nixlore.dev>
In-Reply-To: <379452.patch.b490d92cc706@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.patch.b490d92cc706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1942322139
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  vendorHash = "sha256-A6u7bKI7eoptkjBuXoQlLYHkEVtrl8aNnBb65k1bFno=";
> +
> +  meta = {
> +    description = "Command-line itch.io helper.";
> +    homepage = "http://itch.io";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

Not even Go works on all platforms. Leave it unset to default to all platforms Go supports
