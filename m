From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Fri, 18 Jul 2025 15:22:02 +0000
Message-ID: <425516.rc2216325644@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2216253970@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2216253970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2216325644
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

Is `required` the right term? I don't know. The main idea here is to *contrast* it with `(if applicable)` in the other header to indicate that these should be considered as "always applies".

If we soften this to "almost always applies", then it still misses the point. Those who don't *know*, should assume these always apply. This is what I mean with "required".

Thus, any softening of this condition in a comment directly after would be very much missing the point.

Maybe, having in mind what @MattSturgeon wrote in https://github.com/NixOS/nixpkgs/pull/426309#issuecomment-3088889701, it would be better of as something like `(required to merge)` or so?

I mean we all agree that we **will not merge** anything that is:
- not building or
- not running or
- not following contribution guidelines (at least in general, maybe not down to the last dot)

If we could we would implement CI for all of these, but we have constraints here: Complexity, resources, ..
