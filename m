From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: add notice for authors packaging their own projects
Date: Mon, 23 Jun 2025 10:19:19 +0000
Message-ID: <418943.rc2161247092@nixpkgs.nixlore.dev>
In-Reply-To: <418943.rc2160805620@nixpkgs.nixlore.dev>
References: <418943@nixpkgs.nixlore.dev> <418943.rc2160805620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418943#discussion_r2161247092
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -31,6 +31,7 @@ Before adding a new package, please consider the following questions:
>  * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
>  * Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
>  * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.
> +  * We warmly welcome upstream authors to package and maintain their own projects. However, please note that submitted projects should still have a noticeable number of users. Submitting newly created projects right after they are written is also generally discouraged. Nixpkgs is not an advertising platform for newly launched projects.

> This is to resolve [#418943 (comment)](https://github.com/NixOS/nixpkgs/pull/418943#discussion_r2160351929)

Sorry, I had not read the previous comments.

> In general i believe we should avoid any "don't do x because it is discouraged". It's an appeal to authority not reason. A reader might be prone to think "says who?"

Agreed.

How about:

```suggestion
  * We warmly welcome upstream authors to package and maintain their own projects. However, Nixpkgs is not an advertising platform for newly launched projects. Before introducing a package to Nixpkgs, it should already have a noticeable number of users. 
```
