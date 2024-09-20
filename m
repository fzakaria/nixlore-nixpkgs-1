From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Doc: clarify mkDerivation argument handling
Date: Fri, 20 Sep 2024 13:42:32 +0000
Message-ID: <343247.rc1768647399@nixpkgs.nixlore.dev>
In-Reply-To: <343247.patch.e9c2087c5307@nixpkgs.nixlore.dev>
References: <343247@nixpkgs.nixlore.dev> <343247.patch.e9c2087c5307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343247#discussion_r1768647399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -57,7 +57,7 @@ let
>      :::{.note}
>      This is used as the fundamental building block of most other functions in Nixpkgs for creating derivations.
>  
> -    Most Arguments are transparently forwarded to [`builtins.derivation`](https://nixos.org/manual/nix/stable/language/derivations).
> +    Most Arguments are also passed through to the underlying call of [`builtins.derivation`](https://nixos.org/manual/nix/stable/language/derivations).

```suggestion
    Most arguments are also passed through to the underlying call of [`builtins.derivation`](https://nixos.org/manual/nix/stable/language/derivations).
```

Not trying to start an argument ;)
