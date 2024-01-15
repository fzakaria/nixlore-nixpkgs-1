From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Mon, 15 Jan 2024 23:21:04 +0000
Message-ID: <278956.rc1452796108@nixpkgs.nixlore.dev>
In-Reply-To: <278956.rc1449139096@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.rc1449139096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1452796108
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
>  
> -```ShellSession
> -$ docker images
> -REPOSITORY   TAG      IMAGE ID       CREATED              SIZE
> -hello        latest   de2bf4786de6   About a minute ago   25.2MB
> -```
> +  If a derivation is used in this attribute, its output path will be used instead.
> +  Because of this, it's a common usage to see `pkgs.buildEnv` used in this attribute.

It would make sense to introduce these terms in some sort of orientation article on nix.dev, but really this is a matter of definitions, so it should find a place in the Nixpkgs manual (which prominently doesn't have a glossary yet).
