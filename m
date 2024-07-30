From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: init at 2024.5.0 & nixos/misskey: init module
Date: Tue, 30 Jul 2024 22:29:36 +0000
Message-ID: <319348.rc1697672825@nixpkgs.nixlore.dev>
In-Reply-To: <319348.rc1694952392@nixpkgs.nixlore.dev>
References: <319348@nixpkgs.nixlore.dev> <319348.rc1694952392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319348#discussion_r1697672825
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    nodejs
> +    pnpm.configHook
> +    makeWrapper
> +    python3
> +  ];
> +
> +  patches = [
> +    ./pnpm_version.patch

..appearently that patch is not necessary after all, I thought I got build failures without it in the beginning but the package seems to build fine without it, so I removed it again.
