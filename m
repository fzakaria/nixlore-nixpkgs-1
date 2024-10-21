From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: extend section on getting your PR merged
Date: Mon, 21 Oct 2024 21:15:39 +0000
Message-ID: <350227.rc1809548377@nixpkgs.nixlore.dev>
In-Reply-To: <350227.patch.ec3c0f58bcd3@nixpkgs.nixlore.dev>
References: <350227@nixpkgs.nixlore.dev> <350227.patch.ec3c0f58bcd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350227#discussion_r1809548377
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -689,7 +691,9 @@ Ask them nicely whether they still intend to review your PR and find yourself an
>  
>  ### How can I get a committer to look at my PR?
>  
> -- Simply wait. Reviewers frequently browse open PRs and may happen to run across yours and take a look.
> +- Improve skimmability: use a simple descriptive PR title (details go in commit titles) outlining _what_ is done, possibly also _why_.

```suggestion
- Improve skimmability: use a simple descriptive PR title (details go in commit titles) outlining _what_ is done and _why_.
```

The why is the most important thing of any communication that isn't the code itself. If the the diff is huge, a "what" is helpful, and most changes should be small anyway in order to be reviewable.
