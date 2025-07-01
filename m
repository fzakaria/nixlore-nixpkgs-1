From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 11:48:09 +0000
Message-ID: <421104.rc2177389102@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177389102
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -521,29 +521,29 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>  
> -Package version upgrades usually allow for simpler commit messages, including attribute name, old and new version, as well as a reference to the relevant release notes/changelog.
> -Every once in a while a package upgrade requires more extensive changes, and that subsequently warrants a more verbose message.
> +Simple package version updates need to include the attribute name, old and new versions, as well as a reference to the release notes or changelog.
> +Package upgrades with more extensive changes require more verbose commit messages.
>  
> -Pull requests should not be squash merged in order to keep complete commit messages and GPG signatures intact and must not be when the change doesn't make sense as a single commit.
> +Pull requests should not be squash-merged to keep complete commit messages and GPG signatures intact and must not be, when the change doesn't make sense as a single commit.

Perhaps this makes sense as two sentences?

> Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> Many pull requests don't make sense as a single commit anyway.

I'm not happy with my wording, but I think it highlights that the original sentence could be structured better.

---

Perhaps this is highlighting that we should consider disallowing squash-merges altogether? In most cases a PR author can fix their history themselves. In other cases a committer can usually push to the PR branch.

It is still possible that "allow maintainers to commit" is disabled and the PR author is incapable of rewriting git history... But it seems unlikely, and I'm still not convinced squash-merege is appropriate even in the majority of _those_ cases.
