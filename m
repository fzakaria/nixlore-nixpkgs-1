From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: expose tag/release changelogs in meta
Date: Thu, 23 Apr 2026 20:12:14 +0000
Message-ID: <383154.c4307626339@nixpkgs.nixlore.dev>
In-Reply-To: <383154@nixpkgs.nixlore.dev>
References: <383154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383154#issuecomment-4307626339
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I can't open the repo url from the editor, because we hide the link in the fetcher meta then I'm opposed. That breaks my contribution and review flow too hard.

And whether a repo uses tags/releases for changelogs or something else is also nothing we can infer in the fetcher.
