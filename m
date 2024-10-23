From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 00:57:59 +0000
Message-ID: <350395.rc1811612071@nixpkgs.nixlore.dev>
In-Reply-To: <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811612071
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +  stdenv.mkDerivation {
> +    name = "baz-1.2.3";
> +    # ...
> +    buildInputs = [ apple-sdk_12 libfoo ]; # Builds with the 12.3 SDK
> +  }
> +  ```
> +
> +- Many of the SDK libraries are built from source (typically corresponding the source releases for the latest release of macOS). Several of these are propagated to your package automatically. They can be accessed via the `darwin` package set.

```suggestion
- Many of the SDK libraries are built from source (typically corresponding to the source releases for the latest release of macOS). Several of these are propagated to your package automatically. They can be accessed via the `darwin` package set.
```
