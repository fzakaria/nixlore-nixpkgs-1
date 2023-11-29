From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 16:29:06 +0000
Message-ID: <270967.rc1409558532@nixpkgs.nixlore.dev>
In-Reply-To: <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev> <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#discussion_r1409558532
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -442,120 +714,491 @@
> [...]
> -- `buildGoModule` `go-modules` attrs have been renamed to `goModules`.
> +- Mattermost has been upgraded to extended support version 8.1 as the previously
> +  packaged extended support version 7.8 is [reaching end-of-life](https://docs.mattermost.com/upgrade/extended-support-release.html).
> +  Migration may take some time, refer to the [changelog](https://docs.mattermost.com/install/self-managed-changelog.html#release-v8-1-extended-support-release)
> +  and [important upgrade notes](https://docs.mattermost.com/upgrade/important-upgrade-notes.html).
>  
> -- The `fonts.fonts` and `fonts.enableDefaultFonts` options have been renamed to `fonts.packages` and `fonts.enableDefaultPackages` respectively.
> +- The `netdata` package disables cloud support by defaul nowt. To enable it use the `netdataCloud` package.

```suggestion
- The `netdata` package disables cloud support by default now. To enable it use the `netdataCloud` package.
```
