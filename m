From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 18 Apr 2024 14:33:51 +0000
Message-ID: <294988.rc1570890090@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1570890090
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,69 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +  };
> +```
> +
> +::: {.note}
> +It's not recommended to convert existing expressions using the old method to the
> +new one (unless you know what you're doing), since this conversion has the
> +potential to bring changes in their respective [override](#sec-pkg-override)
> +interfaces.

> > Does that mean there will be a bulk migration from the legacy reference approach to the new one?
> 
> Yes:
> 
> #295499
> 

Considering that we are working on the migration, it sounds more self-consistent to ask people to wait for the bulk migration instead of discouraging the migration.

```suggestion
Migration from the legacy method to the new one changes the [override](#sec-pkg-override)
interfaces of existing packages, making it backward incompatible.

Bulk migration is being worked on. Manual migration should only be performed when accompanied by/required by other changes.
```
