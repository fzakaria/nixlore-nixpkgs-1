From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Fri, 11 Jul 2025 14:45:48 +0000
Message-ID: <421104.rc2200916935@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2200916935
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +640,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> -- [@-mention](https://github.blog/news-insights/mention-somebody-they-re-notified/) someone and ask them nicely
> -- Post in one of the channels made for this purpose if there has been no activity for at least one week
> -  - The current "PRs ready for review" or "PRs already reviewed" threads in the [NixOS Discourse](https://discourse.nixos.org/c/dev/14) (of course choose the one that applies to your situation)
> +  Many committers filter open PRs for low-hanging fruit that have already been reviewed.
> +- [@-mention](https://github.blog/news-insights/mention-somebody-they-re-notified/) someone and ask them nicely.
> +- Post in one of the channels made for this purpose if there has been no activity for at least one week:
> +  - The current "PRs ready for review" or "PRs already reviewed" threads in the [NixOS Discourse](https://discourse.nixos.org/c/dev/14).
>    - The [Nixpkgs Review Requests Matrix room](https://matrix.to/#/#review-requests:nixos.org).

While I have blocked linking to these threads twice before on grounds of it making them less effective (https://github.com/NixOS/nixpkgs/pull/357528#issuecomment-2600932225 and https://github.com/NixOS/nixpkgs/pull/419690#issuecomment-3010316960), I will not advocate removing them now that they have been merged in. 

I will however encourage those seeking to request a review to diffuse across more platforms.

```suggestion
  - The [Nixpkgs Review Requests Matrix room](https://matrix.to/#/#review-requests:nixos.org).
  - Similar threads/rooms in unofficial NixOS spaces, such as Discord. 
```
