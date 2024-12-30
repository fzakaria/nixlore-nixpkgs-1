From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: remove outdated references to CODEOWNERS
Date: Mon, 30 Dec 2024 22:36:04 +0000
Message-ID: <369505.rc1899827842@nixpkgs.nixlore.dev>
In-Reply-To: <369505.patch.bd98340542c6@nixpkgs.nixlore.dev>
References: <369505@nixpkgs.nixlore.dev> <369505.patch.bd98340542c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369505#discussion_r1899827842
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -351,5 +351,5 @@ Here are some additional tips that didn't fit in above.
>          and work the new member into the `haskell-updates` rotation.
>  
>      1.  Optionally, have the new member add themselves to the Haskell
> -        section in [`CODEOWNERS`](../../../.github/CODEOWNERS).  This
> +        section in [`OWNERS`](../../../ci/CODEOWNERS).  This

```suggestion
        section in [`OWNERS`](../../../ci/OWNERS).  This
```
