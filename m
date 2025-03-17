From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 17 Mar 2025 06:40:56 +0000
Message-ID: <369283.rc1998037075@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1998037075
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "my-typst-package";
> +  version = "0.0.1";
> +  src = fetchurl { ... };
> +  typstDeps = with typstPackages; [ cetz_0_3_0 ];
> +}
> +```
> +
> +Note that every custom package is scoped in `@preview`, as shown below. To not violating the semantics of `@preview`, it is recommended to use this only for patching existing packages from Typst Universe.

```suggestion
Note that every custom package is scoped in `@preview`, as shown below. In order to avoid violating the semantics of `@preview`, it is recommended to use this only for patching existing packages from Typst Universe.
```

I am not sure if "To not violating" is grammatically correct.
