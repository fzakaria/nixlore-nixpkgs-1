From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: init stdenv.mkDerivation doc-comment
Date: Thu, 19 Sep 2024 14:54:33 +0000
Message-ID: <343031.rc1766987971@nixpkgs.nixlore.dev>
In-Reply-To: <343031.patch.f14a171413e0@nixpkgs.nixlore.dev>
References: <343031@nixpkgs.nixlore.dev> <343031.patch.f14a171413e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343031#discussion_r1766987971
X-GitHub-Login: fricklerhandwerk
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

```suggestion
    Arguments are transparently forwarded to [`builtins.derivation`](https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations).
```

I'm not sure what this is supposed to mean though. Are *all* arguments passed through to `builtins.derivation`? If so: 

```suggestion
    All arguments are also passed through to to the underlying call to [`builtins.derivation`](https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations).
```

Otherwise, please clarify.
