From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Thu, 14 Mar 2024 15:59:26 +0000
Message-ID: <294383.rc1525130318@nixpkgs.nixlore.dev>
In-Reply-To: <294383.rc1519257501@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev> <294383.rc1519257501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#discussion_r1525130318
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -740,3 +740,23 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +- `meta = with lib; { ... }`
> +  this allows you to not have to write `lib` twice for `licenses` and `maintainers`, at the cost of nesting `with`.
> +
> +unaccaptable uses:
> +- `with lib;` anywhere outside of `meta`
> +- nested `with` anywhere outside of `meta`
> +- `with` at the top of a file
> +- `with` at the start of an expression that spans

Maybe just
```suggestion
- `with` at the start of a longer expression that might not fit onto a single screen.
```
