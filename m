From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc: mention adding maintainers must be done in a separate commit
Date: Sat, 24 May 2025 13:10:45 +0000
Message-ID: <410292.rc2105813121@nixpkgs.nixlore.dev>
In-Reply-To: <410292.patch.2d63d31929c8@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev> <410292.patch.2d63d31929c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292#discussion_r2105813121
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -40,6 +40,8 @@ In order to do so, add yourself to the
>  [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
>  package's `meta.maintainers` list, and send a PR with the changes.
>  
> +If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), do your change to `maintainer-list.nix` in a separate commit.

```suggestion
If you're adding yourself as a maintainer as part of another PR (in which
you become a maintainer of a package, for example), do your change to
`maintainer-list.nix` in a separate commit.
```
Keep their format
