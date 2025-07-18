From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Fri, 18 Jul 2025 14:49:44 +0000
Message-ID: <425516.rc2216253970@nixpkgs.nixlore.dev>
In-Reply-To: <425516.patch.476ea979028c@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.patch.476ea979028c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2216253970
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -8,7 +8,8 @@ For new packages please briefly describe the package or provide a link to its ho
> 
>  ## Things done
> 
> -
> +

Change this header and comment to:

```
 ## Things done before review (required)
```

We can bikeshed on "before review" - my intent is to invite contributors to do that on their own already, to reduce feedback cycles.

*If* you want a softening comment, then maybe something along the lines of what you proposed in https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2216179041: "do what you can". That's to encourage people to put up incomplete PRs as well. But ultimately, these things will have to be done...
