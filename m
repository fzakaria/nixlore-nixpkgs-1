From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 12:14:12 +0000
Message-ID: <421104.rc2179898399@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179898399
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +642,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> +Doing multiple unrelated changes in a single commit can become hard to review quickly.
> +Thus, consider dividing your change into multiple atomic commits.
>  There is a balance to strike however: over-fragmentation causes friction.
>  
> -The code artefacts are the hardest for committers to assess because PRs touch all sorts of components: applications, libraries, NixOS modules, editor plugins and many many other things.
> -Any individual committer can only really assess components that they themselves know how to use however and yet they must still be convinced somehow.
> -There isn't a good generic solution to this but there are some ways easing the committer's job here:
> +The artifacts are the hardest to assess because PRs touch all sorts of components: applications, libraries, NixOS modules, editor plugins and many other things.

Second time seeing "artifacts" used. Again, maybe this is a "me" issue, but I'm not clear what it means in this context.

Looking at the full file, "artifact" is present 3 times, none of which provide any definition or clarity. So I think we can treat this as jargon and either rephrase or define.

In this instance, it feels like it's referring back to the 3-point bullet list (despite that being in a different "section").
