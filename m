From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Tue, 29 Oct 2024 11:10:45 +0000
Message-ID: <351744.rc1820595783@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1820595783
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,39 @@ to the team without an approval by at least one existing member.
> [...]
>  are available under `./scripts/`.  See its [README](./scripts/README.md)
>  for further information.
> +
> +# Guidelines for Committers
> +
> +When merging changes, care must be taken to reduce impact to the `master`
> +branch. If a commit breaks evaluation in `master` it could make it into new PR
> +branches and cause further breakage.

```suggestion
branch. If a commit breaks evaluation, it will affect Ofborg evaluation results
in other pull requests and block hydra CI, thus introducing chaos to our workflow.
```
