From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sun, 02 Jun 2024 14:07:46 +0000
Message-ID: <289690.rc1623432712@nixpkgs.nixlore.dev>
In-Reply-To: <289690.r2092324124@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.r2092324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1623432712
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/make-texinfo.nix b/pkgs/development/tools/misc/texinfo/make-texinfo.nix
> @@ -0,0 +1,132 @@
> [...]
> +  gawk,
> +  freebsd,
> +  ncurses,
> +  procps,
> +  # we are a dependency of gcc, this simplifies bootstraping
> +  interactive ? false,
> +  meta,
> +}:

```
{ ...
, ...
```

Again.
