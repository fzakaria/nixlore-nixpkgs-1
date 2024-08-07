From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] [Backport release-24.05] Update open-webui to 0.3.12
Date: Wed, 07 Aug 2024 10:20:34 +0000
Message-ID: <332915.c2273130852@nixpkgs.nixlore.dev>
In-Reply-To: <332915@nixpkgs.nixlore.dev>
References: <332915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332915#issuecomment-2273130852
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why the CI job "Cherry-picks" is failing?

I had to resolve conflicts in two packages: `jaxlib` and `duckduckgo-search`. These are the two packages that the CI is complaining about as well. But the check also says "_Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a ‘failure’_”, so I think we are good.
