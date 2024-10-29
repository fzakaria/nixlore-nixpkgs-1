From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Tue, 29 Oct 2024 11:24:03 +0000
Message-ID: <351744.rc1820614056@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1820614056
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,39 @@ to the team without an approval by at least one existing member.
> [...]
> +likelihood of a delayed NixOS release.
> +
> +These are some example changes and if they are considered a breaking change
> +during a freeze period:
> +
> +- `foo: 1.2.3 -> 1.2.4` - Assuming this package follows semantic versioning and
> +  none of its dependent packages fail to build because of this change, it can be
> +  safely merged.

```suggestion
  safely merged. If it can be confirmed that there is no major change in
  its functionality or API, but only adding new features or fixing bugs, it
  can also be merged.
```
