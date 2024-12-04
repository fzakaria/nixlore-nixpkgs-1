From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: minor refactor to patch section to improve readability
Date: Wed, 04 Dec 2024 08:50:49 +0000
Message-ID: <361688.rc1868988171@nixpkgs.nixlore.dev>
In-Reply-To: <361688.patch.800a736bad98@nixpkgs.nixlore.dev>
References: <361688@nixpkgs.nixlore.dev> <361688.patch.800a736bad98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361688#discussion_r1868988171
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -492,7 +492,9 @@ Examples going from bad to best practices:
>  Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement.
>  When using the `patches` parameter to `mkDerivation`, make sure the patch name clearly describes the reason for the patch, or add a comment.
>  
> -Patches already merged upstream or published elsewhere should be retrieved using `fetchpatch`.
> +### Fetching patches
> +
> +In the interest of keeping our maintenance burden and the size of nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch`:

```suggestion
In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch`:
```
