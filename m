From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Mon, 19 Aug 2024 19:05:09 +0000
Message-ID: <333262.rc1722229647@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1716109480@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1716109480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1722229647
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,32 +3,118 @@
> [...]
> +:   The command(s) run to build the derivation.
> +
> +
>  ::: {.example #ex-runcommand-simple}
>  # Invocation of `runCommand`
> 
>  ```nix
> -(import <nixpkgs> {}).runCommand "my-example" {} ''

Same  ^^'
