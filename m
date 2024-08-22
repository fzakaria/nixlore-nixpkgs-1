From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add customPath support for non-standard PyPI directory structures
Date: Thu, 22 Aug 2024 13:41:00 +0000
Message-ID: <335990.r2254562035@nixpkgs.nixlore.dev>
In-Reply-To: <335990@nixpkgs.nixlore.dev>
References: <335990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335990#pullrequestreview-2254562035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I cannot review this change. Please split the formatting into it's own commit.

Also I think you are understanding this completely wrong. We are relying on none well documented redirects which explicitly do not require parts of the hash. If those files cannot be downloaded without those hashes, it is out of scope of fetchPypi.
