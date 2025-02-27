From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rset: 2.1 -> 3.2
Date: Thu, 27 Feb 2025 00:46:37 +0000
Message-ID: <385404.rc1972635222@nixpkgs.nixlore.dev>
In-Reply-To: <385404.patch.3e39356976d3@nixpkgs.nixlore.dev>
References: <385404@nixpkgs.nixlore.dev> <385404.patch.3e39356976d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385404#discussion_r1972635222
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rset/package.nix b/pkgs/by-name/rs/rset/package.nix
> @@ -1,37 +1,39 @@
> [...]
> +      --replace-fail @rinstall@  $out/bin/rinstall \
> +      --replace-fail @rsub@      $out/bin/rsub
>  
>      substituteInPlace execute.c \
> -      --replace @ssh@     ${openssh}/bin/ssh \
> -      --replace @ssh-add@ ${openssh}/bin/ssh-add \
> -      --replace @tar@     ${gnutar}/bin/tar
> +      --replace-fail @ssh@     ${openssh}/bin/ssh \

Not wanting a change here but I am curious because I want to learn. What is the difference between replace and replace-fail?
