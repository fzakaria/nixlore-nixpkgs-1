From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-diffutils: init at 0.4.2
Date: Thu, 13 Mar 2025 07:53:34 +0000
Message-ID: <389354.rc1992961775@nixpkgs.nixlore.dev>
In-Reply-To: <389354.rc1992339156@nixpkgs.nixlore.dev>
References: <389354@nixpkgs.nixlore.dev> <389354.rc1992339156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389354#discussion_r1992961775
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  checkFlags = [
> +    # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
> +    "--skip=ed_diff::tests::test_permutations"
> +    "--skip=ed_diff::tests::test_permutations_reverse"
> +    "--skip=ed_diff::tests::test_permutations_empty_lines"
> +  ];
> +

It's not yet supported...
```
❯ ./result/bin/diffutils
Usage: ./result/bin/diffutils <from> <to>
❯ ./result/bin/diffutils --help
Unknown option: "--help"
```
