From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 20:59:16 +0000
Message-ID: <340452.rc1755603302@nixpkgs.nixlore.dev>
In-Reply-To: <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1755603302
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -113,920 +113,950 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> +>
> +> Pushing large amounts of auto generated commits into forks is a practical vector for a denial-of-service attack, and was already [demonstrated against GitHub Actions Beta](https://blog.teddykatz.com/2019/11/12/github-actions-dos.html).
> 
> -[github.com/NixOS/nixpkgs/issues?q=is:issue+is:open+"Vulnerability+roundup"](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+%22Vulnerability+roundup%22)
> +## Patches
> 
> -Each issue correspond to a vulnerable version of a package; As a consequence:
> +Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement.

```suggestion
Sometimes, changes are needed to the source to allow building a derivation in Nixpkgs, or to get earlier access to an upstream fix or improvement.
```
