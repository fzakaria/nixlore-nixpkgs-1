From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mongodb: add support for mongodb-ce package
Date: Tue, 21 Jan 2025 21:20:52 +0000
Message-ID: <375587.rc1924377739@nixpkgs.nixlore.dev>
In-Reply-To: <375587.patch.1accb059212d@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev> <375587.patch.1accb059212d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587#discussion_r1924377739
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
> @@ -12,6 +12,7 @@
>    nix-update,
>    gitMinimal,
>    pup,
> +  nixosTests,

Don't use `nixosTests` for checking version, use `versionCheckHook`.

Example: https://github.com/NixOS/nixpkgs/blob/79ade21b8e26f875deb621de8f34a494e2e51bef/pkgs/by-name/ty/typst/package.nix#L10
