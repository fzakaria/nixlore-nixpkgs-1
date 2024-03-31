From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:27:58 +0000
Message-ID: <297654.rc1545558894@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545558894
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -58,9 +116,7 @@ fetchurl {
>  }
>  ```
>  
> -**This will reuse the old contents**.
> -Remember to invalidate the hash argument.
> -You can do this by setting the `hash` attribute to an empty string.
> +**This will produce the same output as before!**.

```suggestion
**This will produce the same output as before!**.
To determine the new hash, set it to an empty value (it's a fake hash, hence the name of the method):
```
