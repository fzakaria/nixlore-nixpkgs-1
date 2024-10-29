From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Tue, 29 Oct 2024 11:36:26 +0000
Message-ID: <351744.rc1820630404@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1820630404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,39 @@ to the team without an approval by at least one existing member.
> [...]
> +  references to the old attribute name with the new name and adds an alias, it
> +  can be merged.
> +- `libpopular: 4.3.2 -> 5.0.0` - If this PR would trigger many rebuilds and/or
> +  target `staging`, it should probably be delayed until after the freeze-period
> +  is over. Alternatively, if this PR is for a popular package and doesn't cause
> +  many rebuilds, it should also be delayed to reduce risk of breakage. If a PR
> +  includes important changes, such as security fixes, it should be brought up to
> +  release managers.

```suggestion
  release managers.
- `nixos/transmission: refactor` - If this PR adjusts the type, default value or effect of
   options in the NixOS module, so that users must rewrite their configuration to keep
   the current behavior unchanged, it should not be merged, as we don't have enough
   time to collect user feedback and avoid possible breakage. However, it should be
   accepted if the previous behavior associated with the modifications has completely
   broken.
```
