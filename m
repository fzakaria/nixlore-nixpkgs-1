From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space2meta: init at 0.2.0
Date: Wed, 07 May 2025 00:18:58 +0000
Message-ID: <404752.rc2076572427@nixpkgs.nixlore.dev>
In-Reply-To: <404752.patch.684380187e30@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev> <404752.patch.684380187e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752#discussion_r2076572427
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2702,6 +2702,7 @@ with pkgs;
>      dual-function-keys =
>        callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix
>          { };
> +    space2meta = callPackage ../tools/inputmethods/interception-tools/space2meta.nix { };

You want to move your package to `pkgs/by-name`, which is the new recommended way for most packages (except some families such as python packages, ...)
