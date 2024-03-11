From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Mon, 11 Mar 2024 07:35:04 +0000
Message-ID: <294383.rc1519257080@nixpkgs.nixlore.dev>
In-Reply-To: <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev> <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#discussion_r1519257080
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -740,3 +740,23 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +- `meta.maintainers = with lib.maintainers; [ ... ]`
> +- for packages with **multiple** licenses: `meta.license = with lib.licenses; [ ... ]`
> +
> +acceptable uses:
> +- `meta = with lib; { ... }`
> +  this allows you to not have to write `lib` twice for `licenses` and `maintainers`, at the cost of nesting `with`.
> +
> +unaccaptable uses:

```suggestion
unacceptable uses:
```
