From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .git-blame-ignore-revs: add formatting change for READMEs
Date: Sun, 29 Jun 2025 20:08:55 +0000
Message-ID: <421095.c3017042385@nixpkgs.nixlore.dev>
In-Reply-To: <421095@nixpkgs.nixlore.dev>
References: <421095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421095#issuecomment-3017042385
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah.. those happen when merging while the workflows are still running. Which I did in this case, because none of the pipelines test *anything* about this file.

I don't think it's worth to spend effort on with required status checks coming up - because that will disallow merging as quickly.
