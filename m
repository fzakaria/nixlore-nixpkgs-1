From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavolctld: init at 1.0.1
Date: Wed, 12 Feb 2025 01:24:48 +0000
Message-ID: <381074.c2652428346@nixpkgs.nixlore.dev>
In-Reply-To: <381074@nixpkgs.nixlore.dev>
References: <381074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381074#issuecomment-2652428346
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking a look at this

> ```diff
> -  src = fetchzip {
> -    url = "https://git.tjkeller.xyz/${pname}/snapshot/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-nmN8bQKQNGpCGvHQnZK9YQgB80SxRSds0V9Y7h/Guh8=";
> +  src = fetchgit {
> +    url = "https://git.tjkeller.xyz/pavolctld";
> +    tag = "v${version}";
> +    hash = "sha256-nmN8bQKQNGpCGvHQnZK9YQgB80SxRSds0V9Y7h/Guh8=";
>    };
> ```

This is cool, I did not realize that fetchgit would be able to fetch the tarball!
