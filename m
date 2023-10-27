From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Fri, 27 Oct 2023 22:17:45 +0000
Message-ID: <263575.rc1375088109@nixpkgs.nixlore.dev>
In-Reply-To: <263575.patch.8feb68f9653d@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev> <263575.patch.8feb68f9653d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#discussion_r1375088109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -266,7 +266,7 @@ for review, which allows you to sidestep this issue.
>  This is not a bulletproof method though, as OfBorg still does review requests even on draft PRs.
>  ```
>  
> -## How to backport pull requests
> +## How to backport pull requests<a name="how-to-backport-pull-requests"></a>

```suggestion
## How to backport pull requests <a name="how-to-backport-pull-requests"></a>
```
When I add a space as suggested above then `pandoc --to gfm` adds a `-` at the end of the automatic `id` of the `h2` tag. I assume pandoc behaves like github in this manner.
