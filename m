From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] Add coq Matrix package 8.18
Date: Mon, 24 Feb 2025 06:12:42 +0000
Message-ID: <373307.rc1967080739@nixpkgs.nixlore.dev>
In-Reply-To: <373307.patch.338729ebe66f@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev> <373307.patch.338729ebe66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307#discussion_r1967080739
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -44,6 +44,7 @@ let
>        coq-elpi = callPackage ../development/coq-modules/coq-elpi {};
>        coq-hammer = callPackage ../development/coq-modules/coq-hammer { };
>        coq-hammer-tactics = callPackage ../development/coq-modules/coq-hammer/tactics.nix { };
> +      coq-matrix = callPackage ../development/coq-modules/coq-matrix { };

```suggestion
      CoqMatrix = callPackage ../development/coq-modules/CoqMatrix { };
```
