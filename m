From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge: Add option for web listening interface
Date: Sun, 04 May 2025 09:16:22 +0000
Message-ID: <398438.r2813407872@nixpkgs.nixlore.dev>
In-Reply-To: <398438@nixpkgs.nixlore.dev>
References: <398438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398438#pullrequestreview-2813407872
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes LGTM. But as @wolfgangwalther pointed out, you need to rebase this to target master.
1. Mark this PR as a draft
2. `git fetch upstream`
3. `git rebase --onto upstream/master HEAD^` (Rebase last commit onto upstream/master)
4. `git push --force`
5. Change target branch on GitHub
6. Mark the PR as ready
