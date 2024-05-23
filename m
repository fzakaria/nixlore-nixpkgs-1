From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta: refactor to use doc-comments
Date: Thu, 23 May 2024 07:07:05 +0000
Message-ID: <313589.rc1611117554@nixpkgs.nixlore.dev>
In-Reply-To: <313589.patch.f6a6d80cd2b4@nixpkgs.nixlore.dev>
References: <313589@nixpkgs.nixlore.dev> <313589.patch.f6a6d80cd2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313589#discussion_r1611117554
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -11,86 +13,221 @@ in
> [...]
> +    Set the nix-env priority of the package.
> +
> +
> +    # Inputs
> +
> +    `priority`
> +
> +    : 1\. Function argument

```suggestion
    `priority`

    : 1\. Function argument

    `drv`

    : 2\. Function argument
```
