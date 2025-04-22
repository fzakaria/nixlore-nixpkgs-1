From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 22:03:41 +0000
Message-ID: <400934.rc2054952330@nixpkgs.nixlore.dev>
In-Reply-To: <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054952330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> +- Later commits that undo changes from earlier commits should be combined.
> 
> -- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> +  For example:
> +  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> +    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +
> +> [!Note]

:+1: I guess we will eventually want rule like this to apply to all guidelines as per https://github.com/NixOS/nixpkgs/issues/387072 but I guess limiting the scope for now is a good start.
