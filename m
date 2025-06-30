From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 00:44:54 +0000
Message-ID: <421104.rc2174030733@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174030733
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -236,38 +242,38 @@ git push origin feature --force-with-lease
> [...]
> -To manually create a backport pull request, follow [the standard pull request process][pr-create], with these notable differences:
> +To manually create a backport, follow [the standard pull request process][pr-create], but:
>  
>  - Use `release-YY.MM` for the base branch, both for the local branch and the pull request.
>  
>  > [!Warning]
> -> Do not use the `nixos-YY.MM` branch, that is a branch pointing to the tested release channel commit
> +> Do not use the `nixos-YY.MM` branch, which is pointing to the tested release channel commit.

```suggestion
> Do not use the `nixos-YY.MM` branch. It points to the latest _tested_ release channel commit.
```
