From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Fri, 11 Jul 2025 16:11:16 +0000
Message-ID: <421104.rc2201148325@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2200885692@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2200885692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2201148325
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +640,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
>  Would you immediately know what the code does or why it is needed by glancing at it?
> -If not, reviewers will notice this and will ask you to clarify the code by refactoring it and/or adding a few explanations in code comments.
> -Doing this preemptively can save you and the committer a lot of time.
> -To better convey the "story" of your change, consider dividing your change into multiple atomic commits.
> +If not, reviewers will notice this and will ask you to clarify the code by refactoring it and/or adding code comments.
> +Doing this preemptively can save a lot of time.
> +Doing multiple unrelated changes in a single commit can become hard to review quickly.
> +Thus, consider dividing your change into multiple atomic commits.

I went with:

```
Doing this preemptively can save a lot of time.
Doing multiple unrelated changes in a single commit can become hard to review quickly.
Thus, consider multiple atomic commits to tell the story of your change.
```

Only the last sentence changed.
