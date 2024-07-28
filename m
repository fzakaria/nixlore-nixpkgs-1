From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 22:52:52 +0000
Message-ID: <326383.rc1694352856@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694316598@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694316598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694352856
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +}
> +```
> +
> +## `pkgs.substituteAll` {#pkgs-substituteall}
> +
> +`pkgs.substituteAll` is a wrapper around [the `substituteAll` function](#fun-substituteAll) provided
> +by the stdenv. It substitutes all instances of `@varName@` in `src` with the value of environment
> +variable `varName`. As this uses the `substituteAll` function, its limitations also apply here,

I'm unclear if you're recommending that I copy the limitations from above, or if that I should remove them because they're already a duplication of existing documentation. I may have misunderstood, but the prior reviewer seems to indicate that I should include them there: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1677007698 -- would a link to the existing function be your preference?
