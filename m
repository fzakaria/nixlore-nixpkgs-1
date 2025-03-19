From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Wed, 19 Mar 2025 07:51:46 +0000
Message-ID: <390624.rc2002661457@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc2001413935@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc2001413935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2002661457
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -506,6 +506,8 @@
>    [Prisma ORM upgrade guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)
>    for more information.
>  
> +- `ociTools.buildContainer` has been removed in favor of `ociTools.buildImage`.

Should we also add an entry regarding the general new OCI interface? If so, should there be a new section created for it? 
Also, the "library" deprecations lists non-lib stuff as of now (e.g. Plasma 5). I moved these to a general deprecations section for now.
