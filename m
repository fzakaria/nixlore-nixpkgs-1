From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Tue, 12 Mar 2024 12:52:13 +0000
Message-ID: <295279.rc1521411874@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1521411874
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,19 +1,87 @@
> [...]
> +
> +  ## optionsAsciiDoc
> +
> +  Documentation rendered as AsciiDoc. This is usefull for e.g. manpages.
> +
> +  Rendering is done using `nixos-render-docs`.
> +
> +  > Note: Nixpkgs uses this to build the man-pages available via `man configuration.nix` on every nixos machine.

Another spelling of "man pages". Also, "NixOS" (capitalization). Also, this is most definitely not the case for _every_ machine.
