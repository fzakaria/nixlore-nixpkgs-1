From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Tue, 18 Mar 2025 16:07:42 +0000
Message-ID: <390624.rc2001413935@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2001413935
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -506,6 +506,8 @@
>    [Prisma ORM upgrade guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)
>    for more information.
>  
> +- `ociTools.buildContainer` has been removed in favor of `ociTools.buildImage`.

```suggestion
- []{#ociTools-removed} `ociTools.buildContainer` has been removed in favor of `ociTools.buildImage`.
```

This needs to live in the Nixpkgs release notes for the redirect to work, and this makes sense because it's a Nixpkgs library.
