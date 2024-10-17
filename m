From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cabal chat cli
Date: Thu, 17 Oct 2024 20:31:34 +0000
Message-ID: <346496.rc1805392553@nixpkgs.nixlore.dev>
In-Reply-To: <346496.patch.c3ea05dab6b9@nixpkgs.nixlore.dev>
References: <346496@nixpkgs.nixlore.dev> <346496.patch.c3ea05dab6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346496#discussion_r1805392553
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabal-cli/package.nix b/pkgs/by-name/ca/cabal-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "cabal-cli";
> +in
> +buildNpmPackage {
> +  inherit version pname;
> +
> +  src = fetchFromGitHub {
> +    owner = "cabal-club";
> +    repo = pname;

```suggestion
    repo = "cabal-cli";
```
