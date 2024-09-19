From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: init stdenv.mkDerivation doc-comment
Date: Thu, 19 Sep 2024 21:02:54 +0000
Message-ID: <343031.rc1767593790@nixpkgs.nixlore.dev>
In-Reply-To: <343031.rc1766987971@nixpkgs.nixlore.dev>
References: <343031@nixpkgs.nixlore.dev> <343031.rc1766987971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343031#discussion_r1767593790
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -42,6 +42,17 @@ let
> [...]
> +    This function returns a derivation.
> +
> +    Full reference see: https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
> +
> +    :::{.note}
> +    This is used as the fundamental building block of most other derivation creating functions in Nixpkgs.
> +
> +    Arguments are transparently forwarded to [`builtins.derivation`](https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations)

Also not always verbatim or "transparent" fwiw
