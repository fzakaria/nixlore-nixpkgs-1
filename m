From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update r-b issue template
Date: Sun, 29 Oct 2023 09:48:00 +0000
Message-ID: <263993.rc1375403691@nixpkgs.nixlore.dev>
In-Reply-To: <263993.rc1375402538@nixpkgs.nixlore.dev>
References: <263993@nixpkgs.nixlore.dev> <263993.rc1375402538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263993#discussion_r1375403691
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/unreproducible_package.md b/.github/ISSUE_TEMPLATE/unreproducible_package.md
> @@ -7,22 +7,62 @@ assignees: ''
> [...]
> -Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.
> +Fixing bit-by-bit reproducibility also has additional advantages, such as
> +avoiding hard-to-reproduce bugs, making content-addressed storage more effective
> +and reducing rebuilds in such systems.
> 
>  ### Steps To Reproduce
> 
> +In the following steps, replace `<package>` with the canonical name of the package.

But that's precisely the instruction, is it missing something?
