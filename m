From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:30:44 +0000
Message-ID: <297654.rc1545559251@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545559251
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -70,28 +126,32 @@ fetchurl {
> [...]
>  
> -When building the recipe, you'll get an error message that you can use to determine the correct hash:
> +When building the package, use the error message to determine the correct hash:
>  
>  ```shell
>  $ nix-build
> -(some output removed for clarity)
> +...

I prefer to be verbose in this case: most people who are familiar with CLIs will understand both "..." and "(some output removed for clarity)", but there is a small amount of less experienced folks who will get a wall of text of output and think something went wrong and never actually read the output.

Using "(some output removed for clarity)" gives them indirect encouragement to read through the wall of text until they find the text they should be reading.

```suggestion
(some output removed for clarity)
```
