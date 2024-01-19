From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Fri, 19 Jan 2024 21:09:36 +0000
Message-ID: <278522.rc1459776649@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1459776649
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,45 @@ in {
> [...]
> +
> +     This is different than pkgs.path if nixpkgs is already in the Nix store,
> +     since pkgs.path is a path to nixpkgs rather than a string-with-context,
> +     and thus its usage typically, undesirably, results in copying this
> +     nixpkgs.
> +
> +     See: https://github.com/NixOS/nix/issues/5868
> +          https://github.com/NixOS/nix/issues/9428

```suggestion
          https://github.com/NixOS/nix/issues/9428
          
          Type: String
```
