From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre-web: kobo support broken
Date: Mon, 12 May 2025 07:08:54 +0000
Message-ID: <405974.c2871155941@nixpkgs.nixlore.dev>
In-Reply-To: <405974@nixpkgs.nixlore.dev>
References: <405974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405974#issuecomment-2871155941
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the very least this regression and fix should be documented somewhere.

Indeed. The author of the commit @getchoo  stated [in the PR](https://github.com/NixOS/nixpkgs/pull/356882) that the commit adheres to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), which it clearly doesn't since it introduced a breaking change without any release notes. And somehow it slipped by all the reviewers and the committer. That isn't very cool :\ Mistakes can happen, of course. But this was also an intentional breaking change.

Thanks @RyanGibb for posting the workaround. I will leave this bug issue open until either the changes to the package are reverted or the release notes are updated.
