From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.22.0 -> 6.0.1
Date: Fri, 06 Dec 2024 15:58:25 +0000
Message-ID: <359944.rc1873559755@nixpkgs.nixlore.dev>
In-Reply-To: <359944.patch.6cedd792b1d0@nixpkgs.nixlore.dev>
References: <359944@nixpkgs.nixlore.dev> <359944.patch.6cedd792b1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359944#discussion_r1873559755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -52,6 +52,11 @@
>    add `vimPlugins.notmuch-vim` to your (Neo)vim configuration if you want the
>    vim plugin.
>  
> +- `prisma` and `prisma-engines` have been updated to version 6.0.0, which
> +  introduces several breaking changes. See the [Prisma ORM upgrade
> +  guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)

```suggestion
  introduces several breaking changes. See the
  [Prisma ORM upgrade guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)
```
splitting links on new lines makes them hard to find again
