From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Wed, 16 Apr 2025 00:27:23 +0000
Message-ID: <345265.rc2045769774@nixpkgs.nixlore.dev>
In-Reply-To: <345265.patch.8d018f0e0725@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.patch.8d018f0e0725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r2045769774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
> @@ -60,6 +60,7 @@
>    version,
>    hash,
>    url,
> +  withUnfree ? false,

How about
```suggestion
  withoutUnfree ? true,
```
since it mostly appears negated?
