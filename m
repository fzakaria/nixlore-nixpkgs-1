From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Sun, 19 Jan 2025 16:39:57 +0000
Message-ID: <350177.rc1921591197@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1921589411@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1921589411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1921591197
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      Includes Daggerfall Unity manual.
> +
> +      ${lib.optionalString includeUnfree ''
> +        This "unfree" variant also includes the manual for Daggerfall (the game, not the open source engine).
> +      ''}
> +    '';
> +    changelog = "https://github.com/Interkarma/daggerfall-unity/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "DaggerfallUnity.x86_64";

Agreed, removing Mac support since I don't know how to do it properly.
