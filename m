From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tests/lua-5: fix checkPropogatedBuildInputs test; cleanup naming; cleanup lint messages
Date: Sun, 16 Mar 2025 15:33:08 +0000
Message-ID: <390140.rc1997645123@nixpkgs.nixlore.dev>
In-Reply-To: <390140.patch.25e5402a4964@nixpkgs.nixlore.dev>
References: <390140@nixpkgs.nixlore.dev> <390140.patch.25e5402a4964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390140#discussion_r1997645123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
> @@ -75,12 +75,12 @@ pkgs.recurseIntoAttrs ({
>  
>    checkWrapping =
>      pkgs.runCommandLocal "test-${lua.name}-wrapping"
> -      ({
> -      })
> -      (''
> +      {
> +      }

Let's change this to `{ }` instead? Further down as well.
