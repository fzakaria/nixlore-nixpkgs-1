From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] decent-sampler: 1.10.0 -> 1.12.1
Date: Sun, 24 Nov 2024 13:27:21 +0000
Message-ID: <358695.c2496001645@nixpkgs.nixlore.dev>
In-Reply-To: <358695@nixpkgs.nixlore.dev>
References: <358695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358695#issuecomment-2496001645
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also to add, the main point of the PR was to remove reliance on archive.org since that site went down a few weeks ago and the package would no longer build. The new PR means that the package is fetched from upstream. Not really a security or critical issue, more like an insurance against future outages.
