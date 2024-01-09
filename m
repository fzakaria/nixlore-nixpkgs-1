From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 3.10.0 -> 3.11.0
Date: Tue, 09 Jan 2024 11:11:37 +0000
Message-ID: <279792.rc1445955362@nixpkgs.nixlore.dev>
In-Reply-To: <279792.patch.bd427105210d@nixpkgs.nixlore.dev>
References: <279792@nixpkgs.nixlore.dev> <279792.patch.bd427105210d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279792#discussion_r1445955362
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -470,8 +470,8 @@ let
>      src = pkgs.fetchFromGitHub {
>        owner = "atlas-engineer";
>        repo = "nyxt";
> -      rev = "3.10.0";
> -      sha256 = "sha256-yEa5Lx1egkg9Jh3EQfvaBQicm31uxIq/3s2NOQUC4uc=";
> +      rev = "3.11.0";
> +      sha256 = "sha256-Nw2r3FdqwxHlq8CrZo7Z423xe0rR5zu+U4dDPdG880M=";

```suggestion
      hash = "sha256-Nw2r3FdqwxHlq8CrZo7Z423xe0rR5zu+U4dDPdG880M=";
```
