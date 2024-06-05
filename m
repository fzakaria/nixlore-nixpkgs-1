From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 15:53:36 +0000
Message-ID: <289690.rc1628034576@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623429955@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623429955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1628034576
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/4.13a.nix b/pkgs/development/tools/misc/texinfo/4.13a.nix
> @@ -1,4 +1,11 @@
> [...]
> +{
> +  stdenv,
> +  fetchurl,
> +  texinfo,
> +  ncurses,
> +  xz,
> +  lib,
> +}:

Possibly I misunderstood the meaning and impact of [RFC 0166](https://github.com/NixOS/rfcs/pull/166), from which I took that [`NixOS/nixfmt`](http://github.com/NixOS/nixfmt) should be used moving forward. From this point of view the [**Code Conventions** in `CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#code-conventions) are outdated.

What's your take on this, @oxij?
