From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Wed, 31 Jul 2024 15:34:44 +0000
Message-ID: <326383.rc1698723097@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1698723097
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,97 @@
> [...]
> +
> +## `pkgs.substituteAll` {#pkgs-substituteall}
> +
> +`pkgs.substituteAll` substitutes all instances of `@varName@` (`@`s included)
> +in file file `src` with the value of the corresponding environment variable. As
> +this uses the `substituteAll` function, its limitations regarding variable names
> +that will or will not be replaced also apply here, and familiarity with [the
> +function's documentation](#fun-substitute) is recommended.

```suggestion
this uses the [`substituteAll`] (#fun-substitute) function, its limitations regarding variable names that will or will not be replaced also apply here.
```

Please don't conceal the origin of recommendations with passive voice. Also I recommend against recommendations in a reference manual. We can just link to authoritative information, the reader can expect to find anything they may still be missing there, and we should expect readers to read what they need. If that's not clear enough, in a different effort we may introduce this convention explicitly.

Also, more words is not always more better. Reference material primarily needs to be scannable for what one needs. Lots of prose tends to obscure key information, so we should try to optimize for brevity and clarity.
