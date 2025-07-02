From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 07:02:44 +0000
Message-ID: <421104.rc2179282975@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177389102@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177389102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179282975
X-GitHub-Login: wolfgangwalther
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

> Perhaps this is highlighting that we should consider disallowing squash-merges altogether?

I have squash merged a few times. I do it when there is no GPG signature anyway, the PR possibly has some open nits that can be committed from suggestions or there had been fixups (but there would be a single commit in the end anyway) and the author had not been responsive. In this case, it seems simpler to do that, than the alternatives. I always take care to keep a commit message if there was one and also add `Co-authored-by: original author`.

But yes... I could probably also do this by pushing to the PR's branch... **if** I could finally figure out how to do that easily without adding every contributor's fork as a remote (not sure whether that is possible, but it's the annoying part for me).

(this might make for a good how-to for committers...)

---

We should probably discuss the merge options in the org-repo?
