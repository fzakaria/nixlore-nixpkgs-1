From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 05 Jun 2024 11:41:29 +0000
Message-ID: <316668.rc1627591586@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1623650482@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1623650482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1627591586
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -50,6 +50,39 @@ let
>        default = false;
>      };
>  
> +    nameSourcesPrettily =  mkOption {

Hm, but why? `nameSourcesPrettily` is shorter and means the same thing.
