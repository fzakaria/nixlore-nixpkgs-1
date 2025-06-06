From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: call out 'src' should ideally point to sources
Date: Fri, 06 Jun 2025 07:47:48 +0000
Message-ID: <413559.rc2131694450@nixpkgs.nixlore.dev>
In-Reply-To: <413559.patch.d311c0eaeb6e@nixpkgs.nixlore.dev>
References: <413559@nixpkgs.nixlore.dev> <413559.patch.d311c0eaeb6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413559#discussion_r2131694450
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -599,6 +599,8 @@ Additional file types can be supported by setting the `unpackCmd` variable (see
>  
>  The list of source files or directories to be unpacked or copied. One of these must be set. Note that if you use `srcs`, you should also set `sourceRoot` or `setSourceRoot`.
>  
> +These should ideally actually be sources and licensed under an free license.  If you have to use a binary upstream release or package non-free software, make sure you correctly mark your derivation as such in the [`sourceProvenance`](#var-meta-sourceProvenance) and [`license`](#sec-meta-license) fields of the [`meta`](#chap-meta) section.

```suggestion
These should ideally actually be sources and licensed under a free license.  If you have to use a binary upstream release or package non-free software, make sure you correctly mark your derivation as such in the [`sourceProvenance`](#var-meta-sourceProvenance) and [`license`](#sec-meta-license) fields of the [`meta`](#chap-meta) section.
```
