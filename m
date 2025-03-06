From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-i2c: init at 0-unstable-2024-12-16
Date: Thu, 06 Mar 2025 15:58:16 +0000
Message-ID: <371679.c2704261604@nixpkgs.nixlore.dev>
In-Reply-To: <371679@nixpkgs.nixlore.dev>
References: <371679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371679#issuecomment-2704261604
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it correct to force push here? I see now that it makes it harder for you to verify that I have addressed the concerns.

Yes, it's entirely OK to force push.

> But otoh, the PR did need to be rebased. Is that something the committer should do instead of me?

No, in the vast majority of cases, you, as the author, are expected to handle this.

> Additionally, should I have squashed into just two commits? (add maintainer and init pkg)

The goal is to have the final commits in the PR "stand alone". Currently, they don't, so yes, please squash the changes you made into the second commit.
