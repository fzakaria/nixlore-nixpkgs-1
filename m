From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 07:34:15 +0000
Message-ID: <421104.rc2174419794@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2174025090@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2174025090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174419794
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -50,99 +52,102 @@ This section describes in some detail how changes can be made and proposed with
> [...]
>  
> -The pull request template helps determine what steps have been made for a contribution so far, and will help guide maintainers on the status of a change.
> -The motivation section of the PR should include any extra details the title does not address and link any existing issues related to the pull request.
> +The pull request template helps to determine which steps have been taken so far.
> +The motivation section should include details the title does not address and link existing related issues.
>  
> -When a PR is created, it will be pre-populated with some checkboxes detailed below:
> +When a PR is created, it will be pre-populated with these checkboxes:

Hm... looking closer, they *already drifted*. But I can't really read more of the wiggle room into the "detailed below".

I went with:

> When a PR is created, it will be pre-populated with some checkboxes.

This is unspecific enough, but still works with the headers coming up next, we don't need `:` or `below:` etc.
