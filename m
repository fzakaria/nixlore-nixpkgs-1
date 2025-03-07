From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.shellcheck: refactor, update docs, and simplify tests
Date: Fri, 07 Mar 2025 23:51:50 +0000
Message-ID: <385940.rc1985855186@nixpkgs.nixlore.dev>
In-Reply-To: <385940.patch.3de1aeac1f3b@nixpkgs.nixlore.dev>
References: <385940@nixpkgs.nixlore.dev> <385940.patch.3de1aeac1f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385940#discussion_r1985855186
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -11,6 +11,9 @@
>  - The hand written `perlPackages.SearchXapian` bindings have been dropped in favor of the (mostly compatible)
>    `perlPackages.Xapian`.
>  
> +- [testers.shellcheck](https://nixos.org/manual/nixpkgs/unstable/#tester-shellcheck) now throws a warning when `name` is not provided.

```suggestion
- [testers.shellcheck](https://nixos.org/manual/nixpkgs/unstable/#tester-shellcheck) now warns when `name` is not provided.
```
