From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Sun, 31 Mar 2024 16:57:00 +0000
Message-ID: <294988.rc1545736470@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1545736470
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,51 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
>  ```nix
>  {
>    youtube-dl = with python3Packages; toPythonApplication youtube-dl;
>  }
>  ```
>  
> +::: {.note} The legacy method is deprecated and should be avoided for new
> +packages; prefer the new method instead.

You need to terminate the `:::`  block with another `:::`. It's similar to how ` ``` ` works in markdown.
The content of the note must be in its own line for it to become a note as well.

```suggestion
::: {.note}
The legacy method is deprecated and should be avoided for new packages; prefer the new method instead.
:::
```
