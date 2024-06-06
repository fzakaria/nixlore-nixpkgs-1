From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 06 Jun 2024 21:27:45 +0000
Message-ID: <309937.rc1630277089@nixpkgs.nixlore.dev>
In-Reply-To: <309937.patch.73616685c5cc@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev> <309937.patch.73616685c5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#discussion_r1630277089
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    sed -i '/^)$/d' cmake/BuildQCoro.cmake

> sed -i '/^)$/d' cmake/BuildQCoro.cmake

This works, but there has to be a better way though I couldn't come up with one when I wrote this originally and still...
