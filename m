From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 10:55:40 +0000
Message-ID: <306767.rc1580862759@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc1580242513@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc1580242513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580862759
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> +{ rev ? "a0f8550034958d71cb998bfc1d029bb02ff83320"
> +, hash ? "sha256-0He3Ryqy4RxYuR2HbwGHJxegfOuKJ91B/JI+z2AK8wk="

> A package being a function, I always felt those should naturally be parameters to this function.
> 
> I know we can also override `src` by duplicating the call to `fetchGitHub`.
> 
> Should I remove those parameters?

Nobody should really ever need to have an easy way to override the rev and hash of a package — if for some reason that's required, `overrideAttrs` is always an option
