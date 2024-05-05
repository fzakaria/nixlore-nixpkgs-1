From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sun, 05 May 2024 04:45:50 +0000
Message-ID: <309032.rc1590207458@nixpkgs.nixlore.dev>
In-Reply-To: <309032.patch.be41c8e76a5f@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.patch.be41c8e76a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1590207458
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -31,5 +31,26 @@ jobs:
> [...]
> +            Backwards-compatible changes that are generally okay to backport:
> +
> +            * [ ] The PR adds new packages, modules and functions
> +            * [ ] The PR adds security fixes
> +            * [ ] The PR contains patch version updates
> +            * [ ] The PR contains minor version updates, which have been verified to include no breaking changes
> +
> +            Breaking changes that are _not_ okay to backport:

I find this actually creates a bit too many checkboxes. Can we shorten this down?
