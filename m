From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Generate and refine documentation for `lib.customisation`
Date: Fri, 20 Oct 2023 19:06:47 +0000
Message-ID: <262301.rc1367401273@nixpkgs.nixlore.dev>
In-Reply-To: <262301.rc1367330327@nixpkgs.nixlore.dev>
References: <262301@nixpkgs.nixlore.dev> <262301.rc1367330327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301#discussion_r1367401273
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -287,7 +320,25 @@ rec {
> [...]
> +       Splice ::
> +         { pkgsBuildBuild :: AttrSet
> +         , pkgsBuildHost :: AttrSet
> +         , pkgsBuildTarget :: AttrSet
> +         , pkgsHostHost :: AttrSet
> +         , pkgsHostTarget :: AttrSet
> +         , pkgsTargetTarget :: AttrSet
> +         }

It renders to a multiple-line code block just like most of the `Example` blocks, at least when viewing the rendered HTML file with Firefox.

This is the first time I use multiple-line `Type` block. I'm not sure if it's the proper representation, but it seems to be more clearly than a super-long single line.
