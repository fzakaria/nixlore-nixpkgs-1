From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: add section on getting your PR merged
Date: Sat, 12 Oct 2024 23:10:08 +0000
Message-ID: <345033.rc1797819734@nixpkgs.nixlore.dev>
In-Reply-To: <345033.rc1780171365@nixpkgs.nixlore.dev>
References: <345033@nixpkgs.nixlore.dev> <345033.rc1780171365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345033#discussion_r1797819734
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -651,3 +651,79 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +This goes hand in hand with [Writing good commit messages](#writing-good-commit-messages).
> +
> +For the code quality assessment, you cannot do anything yourself as only the committer can do this and they already have your code to look at.
> +In order to minimise the need for back and forth though, do take a look over your code changes yourself and try to put yourself into the shoes of someone who didn't just write that code. Would you immediately know what the code does by glancing at it? If not, reviewers will notice this and will ask you to clarify the code by refactoring it and/or adding a few explanations in code comments. Doing this preemptively can save you and the committer a lot of time.
> +
> +The code artefacts are the hardest for committers to assess because PRs touch all sorts of components: applications, libraries, NixOS modules, editor plugins and many many other things. Any individual committer can only really assess components that they themselves know how to use however and yet they must still be convinced somehow. There isn't a good generic solution to this but there are some ways easing the committer's job here:
> +
> +- Provide smoke tests that the committer can run without much research or setup.

I had placed a double space at the end of this to force a line break.

TIL nixpkgs explicitly disallows that:

https://github.com/NixOS/nixpkgs/blob/4e74b7332b0a3cd83c6b6f501a7dfa184a103c36/.editorconfig#L66-L72

This made my editor discard the double space on save unbeknownst to me.  
(You can imagine my confusion when even `fundamental-mode` did this...)
