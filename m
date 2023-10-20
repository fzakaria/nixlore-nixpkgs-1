From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Generate and refine documentation for `lib.customisation`
Date: Fri, 20 Oct 2023 17:47:43 +0000
Message-ID: <262301.rc1367330327@nixpkgs.nixlore.dev>
In-Reply-To: <262301.patch.0695d3e8fe08@nixpkgs.nixlore.dev>
References: <262301@nixpkgs.nixlore.dev> <262301.patch.0695d3e8fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301#discussion_r1367330327
X-GitHub-Login: fricklerhandwerk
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

Will this render to something that makes sense? To be clear, it's not wrong to do it that way, but if it ends up as a messy pile of characters we may have to reconsider how to present it.
