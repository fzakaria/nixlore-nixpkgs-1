From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: Add option for middle click scroll
Date: Wed, 19 Jun 2024 21:16:23 +0000
Message-ID: <320979.rc1646694041@nixpkgs.nixlore.dev>
In-Reply-To: <320979.patch.f935b3d0d010@nixpkgs.nixlore.dev>
References: <320979@nixpkgs.nixlore.dev> <320979.patch.f935b3d0d010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320979#discussion_r1646694041
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -16,6 +16,7 @@
>    pnpm,
>    nodejs,
>    withTTS ? true,
> +  withMiddleClickScroll ? false,

```suggestion
  withMiddleClickScroll ? true,
```
not much reason to leave this out by default, as i don't imagine it would actually break anything
