From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix cross: appstream, wlroots, wlogout
Date: Fri, 19 Apr 2024 08:56:49 +0000
Message-ID: <305241.rc1572057340@nixpkgs.nixlore.dev>
In-Reply-To: <305241.patch.11dd670459fb@nixpkgs.nixlore.dev>
References: <305241@nixpkgs.nixlore.dev> <305241.patch.11dd670459fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305241#discussion_r1572057340
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -79,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
>      vala
>      gperf
>    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    # TODO(Mindavi): Probably should be done for _all_ cross cases?

Why is appstream related here?
