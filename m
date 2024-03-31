From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sun, 31 Mar 2024 04:38:22 +0000
Message-ID: <299986.rc1545541555@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1545541555
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1278,7 +1280,9 @@ runTests {
>        expected = builtins.toJSON val;
>    };
>  
> -  /* right now only invocation check */
> +  /**
> +    right now only invocation check
> +  */

This should go back to a normal comment.
