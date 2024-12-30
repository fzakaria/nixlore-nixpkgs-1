From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Mon, 30 Dec 2024 16:10:00 +0000
Message-ID: <368656.c2565669169@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#issuecomment-2565669169
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some other template-related issues that this PR could fix:
> 
>     * [Appropriate package guidelines, for package requests #310220](https://github.com/NixOS/nixpkgs/issues/310220)
> 
>     * [Documentation: github template for build failures could be more clear about getting `meta.maintainers` #351245](https://github.com/NixOS/nixpkgs/issues/351245)
> 
>     * [Issue Template for Security notifications #177654](https://github.com/NixOS/nixpkgs/issues/177654)

This PR already fixes one of those by telling users to check [s.n.o](https://search.nixos.org/) instead of `meta.maintainers`. Can't we fix the others in separate PRs? They'll be easier to review that way.
