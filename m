From: "joyanhui" <joyanhui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] another-redis-desktop-manager: init at 1.7.1
Date: Wed, 19 Feb 2025 10:51:24 +0000
Message-ID: <383253.rc1961453795@nixpkgs.nixlore.dev>
In-Reply-To: <383253.patch.c9d6c8a16c49@nixpkgs.nixlore.dev>
References: <383253@nixpkgs.nixlore.dev> <383253.patch.c9d6c8a16c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383253#discussion_r1961453795
X-GitHub-Login: joyanhui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/another-redis-desktop-manager/package.nix b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    version
> +    src
> +    meta
> +    ;
> +  extraPkgs = pkgs: [
> +    libxshmfence
> +  ];
> +  extraInstallCommands = ''

Thank you for your thorough review. I am resubmitting the revised RP for your consideration.
https://github.com/NixOS/nixpkgs/pull/383343
