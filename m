From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add completions to spacectl
Date: Tue, 19 Nov 2024 16:14:29 +0000
Message-ID: <357298.rc1848657645@nixpkgs.nixlore.dev>
In-Reply-To: <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
References: <357298@nixpkgs.nixlore.dev> <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357298#discussion_r1848657645
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacectl/package.nix b/pkgs/by-name/sp/spacectl/package.nix
> @@ -2,6 +2,7 @@
>    lib,

```suggestion
  lib,
  stdenv,
```
