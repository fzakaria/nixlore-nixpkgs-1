From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] melpaBuild: improve UX
Date: Fri, 31 May 2024 11:01:23 +0000
Message-ID: <316107.rc1622247733@nixpkgs.nixlore.dev>
In-Reply-To: <316107.patch.7f5aedecb5e7@nixpkgs.nixlore.dev>
References: <316107@nixpkgs.nixlore.dev> <316107.patch.7f5aedecb5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316107#discussion_r1622247733
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
> @@ -35,25 +35,31 @@ in
> [...]
> +    Default: pname
>    */
> -, ename ? null
> +, ename ? pname
>  , version
> -, recipe
> +  /*
> +    commit: Optioal package history commit.  Default: src.rev or "unknown"

Typo:

```suggestion
    commit: Optional package history commit.  Default: src.rev or "unknown"
```
