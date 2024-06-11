From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Tue, 11 Jun 2024 06:48:53 +0000
Message-ID: <315909.rc1634291465@nixpkgs.nixlore.dev>
In-Reply-To: <315909.patch.ff28f01f77ad@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.patch.ff28f01f77ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1634291465
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -576,13 +576,13 @@ This allows the function to produce reproducible images.
>  
>  `passthru` (Attribute Set; _optional_)
>  
> -: Use this to pass any attributes as [passthru](#var-stdenv-passthru) for the resulting derivation.
> +: Use this to pass any attributes as [passthru](#chap-passthru) for the resulting derivation.

```suggestion
: Use this to pass any attributes as [`passthru`](#chap-passthru) for the resulting derivation.
```
