From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Mon, 30 Sep 2024 21:55:47 +0000
Message-ID: <345265.rc1781814720@nixpkgs.nixlore.dev>
In-Reply-To: <345265.r2338675417@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.r2338675417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781814720
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
> @@ -56,6 +56,7 @@
>  , version
>  , hash
>  , url
> +, apple-emoji

Would normally be a nit, but since this is a public‐facing API: we generally name package flags as camel‐case `with*` or `enable*`, so I would prefer e.g. `withUnfree` or `withAppleEmoji` here to distinguish it from a package name.

Though, I guess the fact that the hashes are different means that maybe this isn’t exposed via `.override`?
