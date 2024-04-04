From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Thu, 04 Apr 2024 04:34:21 +0000
Message-ID: <299986.rc1550909674@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1550909674
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1,17 +1,21 @@
> [...]
> -Since these tests are implemented with Nix evaluation, error checking is limited to what `builtins.tryEval` can detect, which is `throw`'s and `abort`'s, without error messages.
> -If you need to test error messages or more complex evaluations, see ./modules.sh, ./sources.sh or ./filesystem.sh as examples.
> +  Since these tests are implemented with Nix evaluation,
> +  error checking is limited to what `builtins.tryEval` can detect,
> +  which is `throw`'s and `abort`'s, without error messages.
>  
> -To run these tests:
> +  If you need to test error messages or more complex evaluations,

```suggestion
  If you need to test error messages or more complex evaluations, see
```
