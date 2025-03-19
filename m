From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Wed, 19 Mar 2025 08:05:22 +0000
Message-ID: <390624.rc2002683345@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc2001413935@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc2001413935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2002683345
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

Added a "highlights" section, similar to what we have in the NixOS release notes.
