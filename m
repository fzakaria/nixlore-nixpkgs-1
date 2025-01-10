From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] workflows: small refactors
Date: Fri, 10 Jan 2025 17:36:32 +0000
Message-ID: <371216.c2583329187@nixpkgs.nixlore.dev>
In-Reply-To: <371216@nixpkgs.nixlore.dev>
References: <371216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371216#issuecomment-2583329187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only feedback I have is that I don't think [27d5f29](https://github.com/NixOS/nixpkgs/commit/27d5f29cdf986a7c621adc50c72405d6a5c68c2b) should be done, because it could happen that the base branch changes between the different jobs. The original code "pinned" the base branch commit.

Ah, right. That is a left-over before I started to understand the nuances between what I then called "base commit" and "target commit" later. Good catch, thanks!

Imho the "needs attrs" is still not required for the "Eval nixpkgs with aliases enabled" job, though - so I left that one line of this commit in there. Let me know if you think otherwise.
