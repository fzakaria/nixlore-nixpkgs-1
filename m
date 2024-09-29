From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: add section on getting your PR merged
Date: Sun, 29 Sep 2024 21:07:45 +0000
Message-ID: <345033.rc1780171439@nixpkgs.nixlore.dev>
In-Reply-To: <345033.patch.22db2dc95358@nixpkgs.nixlore.dev>
References: <345033@nixpkgs.nixlore.dev> <345033.patch.22db2dc95358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345033#discussion_r1780171439
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -651,3 +651,79 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +For the code quality assessment, you cannot do anything yourself as only the committer can do this and they already have your code to look at.
> +In order to minimise the need for back and forth though, do take a look over your code changes yourself and try to put yourself into the shoes of someone who didn't just write that code. Would you immediately know what the code does by glancing at it? If not, reviewers will notice this and will ask you to clarify the code by refactoring it and/or adding a few explanations in code comments. Doing this preemptively can save you and the committer a lot of time.
> +
> +The code artefacts are the hardest for committers to assess because PRs touch all sorts of components: applications, libraries, NixOS modules, editor plugins and many many other things. Any individual committer can only really assess components that they themselves know how to use however and yet they must still be convinced somehow. There isn't a good generic solution to this but there are some ways easing the committer's job here:
> +
> +- Provide smoke tests that the committer can run without much research or setup.
> +  Committers usually don't have the time or interest to learn how your component works and how they could test its functionality. If you can provide a quick guide on how to use the component in a meaningful way or a ready-made command that demonstrates that the package works as expected, the committer can easily convince themselves that your change is good.
> +  If it's automate-able, you could even turn this smoke test into an automated NixOS test which reviewers could simply run via Nix.

```suggestion
  If it can be automated, you could even turn this smoke test into an automated NixOS test which reviewers could simply run with Nix.
```
