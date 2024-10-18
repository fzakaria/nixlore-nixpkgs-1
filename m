From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-js: 2.5.304 -> 2.5.305, reduce closure size by 50%
Date: Fri, 18 Oct 2024 18:56:04 +0000
Message-ID: <349571.rc1806904525@nixpkgs.nixlore.dev>
In-Reply-To: <349571.patch.3dc2d9597203@nixpkgs.nixlore.dev>
References: <349571@nixpkgs.nixlore.dev> <349571.patch.3dc2d9597203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349571#discussion_r1806904525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
> @@ -2,13 +2,18 @@
> [...]
>      url = "https://github.com/Requarks/wiki/releases/download/v${version}/${pname}.tar.gz";
> -    sha256 = "sha256-w89+X3sqZPlX7EuK/g2oATHqlpx1br/Njh81vZt8zYM=";
> +    sha256 = "sha256-beP9k1msJjg9IQbU/CmzTodjMvUnWrLYcw0EleR1OJk=";
>    };
>  
> +  preUnpack = ''
> +    mkdir source
> +    cd source

Maybe we should add a very short comment
