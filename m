From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pimsync: 0.1.0 -> 0.2.0
Date: Sat, 08 Feb 2025 21:25:35 +0000
Message-ID: <380387.c2645949097@nixpkgs.nixlore.dev>
In-Reply-To: <380387@nixpkgs.nixlore.dev>
References: <380387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380387#issuecomment-2645949097
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PIMSYNC_VERSION` is included very intentionally as pimsync relies on `git-describe` to generate the version string now. See the [packaging part](https://git.sr.ht/~whynothugo/pimsync#packaging) of the readme and the linked commit in the PR message. I guess one could use `env.PIMSYNC_VERSION` instead, and I'd be happy to if you prefer this.
I squashed the two commits now.
