From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Tue, 14 May 2024 07:22:41 +0000
Message-ID: <269369.rc1599506498@nixpkgs.nixlore.dev>
In-Reply-To: <269369.patch.499956e475a9@nixpkgs.nixlore.dev>
References: <269369@nixpkgs.nixlore.dev> <269369.patch.499956e475a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269369#discussion_r1599506498
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/iup/default.nix b/pkgs/development/libraries/iup/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +, lsb-release
> +, which
> +, pkg-config
> +, gtk3
> +, cd
> +, libGLU
> +, ftgl

Trailing whitespace here fails the editorconfig check.
