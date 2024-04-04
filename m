From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 02:50:12 +0000
Message-ID: <294988.rc1550799199@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1550799199
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,55 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
>  ```
>  
> +::: {.note}
> +The legacy method is deprecated and should be avoided for new packages; prefer
> +the new method instead.
> +:::
> +
> +##### New Method {#topythonapplication-function-new-method}

```suggestion
##### Convert and register under name-based package directories {#topythonapplication-function-by-name}
```
