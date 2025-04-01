From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Arandr nondeterministic fix
Date: Tue, 01 Apr 2025 19:21:56 +0000
Message-ID: <395245.r2733809353@nixpkgs.nixlore.dev>
In-Reply-To: <395245@nixpkgs.nixlore.dev>
References: <395245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395245#pullrequestreview-2733809353
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for figuring it out and fixing it again!

I confirm it is deterministic now, the patch looks good.

I see you are a bit new to git, [this part in CONTIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests) could be helpful, but feel free to ask for help :)

Please squash your commits into one (the first commit wouldn't work without the second) and name the PR title similarly, for example: `arandr: make reproducible by setting mtime=0`.
