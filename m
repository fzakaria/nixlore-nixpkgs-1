From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dub: 1.33.0 -> 1.38.0
Date: Thu, 06 Jun 2024 07:47:34 +0000
Message-ID: <293624.rc1628943852@nixpkgs.nixlore.dev>
In-Reply-To: <293624.patch.4599a6f571f3@nixpkgs.nixlore.dev>
References: <293624@nixpkgs.nixlore.dev> <293624.patch.4599a6f571f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293624#discussion_r1628943852
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dub/package.nix b/pkgs/by-name/du/dub/package.nix
> @@ -1,56 +1,45 @@
> [...]
> -    done
> -    if [ "$dc" == "" ]; then
> -      exit "Error: could not find D compiler"
> -    fi
> -    echo "$dc_ found and used as D compiler to build $pname"
> -    $dc ./build.d
> -    ./build
> +    runHook preBuild

nit pick 

usually there is a new line after runHook pre and new line before runHook post, but I'll leave it up to you
