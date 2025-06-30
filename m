From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 00:38:24 +0000
Message-ID: <421104.rc2174027996@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2174027996
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -185,31 +190,32 @@ Review uncommitted changes:
> [...]
> +For example, if you make a change to `texlive`, you probably would only check the binaries associated with the change you made, rather than testing all of them.
>  
>  #### Meets Nixpkgs contribution standards
>  
>  The last checkbox is about whether it fits the guidelines in this `CONTRIBUTING.md` file.
> -This document has detailed information on standards the Nix community has for commit messages, reviews, licensing of contributions you make to the project, etc...
> -Everyone should read and understand the standards the community has for contributing before submitting a pull request.
> +This document has detailed information on standards for commit messages, reviews, licensing of contributions, etc...

```suggestion
This document details our standards for commit messages, reviews, licensing of contributions, etc...
```
